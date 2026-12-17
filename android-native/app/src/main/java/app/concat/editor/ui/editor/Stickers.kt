// SPDX-License-Identifier: AGPL-3.0-or-later
// SPDX-FileCopyrightText: 2026 Jareer Abdullah

package app.concat.editor.ui.editor

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.platform.LocalContext
import android.content.Context
import androidx.annotation.StringRes
import app.concat.editor.R
import androidx.compose.ui.res.stringResource
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.lazy.grid.rememberLazyGridState
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.produceState
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.layout.ContentScale
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.material3.OutlinedTextField
import androidx.compose.ui.unit.sp
import app.concat.editor.ui.components.ConcatIcon
import app.concat.editor.ui.icons.ConcatIcons
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.scale
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.graphics.vector.PathParser
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import app.concat.editor.api.ShapeCard
import app.concat.editor.ui.components.PanelLabel
import app.concat.editor.ui.components.ToolPanel
import app.concat.editor.ui.theme.ConcatColors
import app.concat.editor.ui.theme.ConcatType
import app.concat.editor.ui.theme.Radii
import app.concat.editor.ui.theme.Spacing

/** How a card is named and drawn: the window's Stickers page, line for line (media-pane.slint). */
private class CardLook(@StringRes val label: Int, val path: String)

private val LOOKS = mapOf(
    "square" to CardLook(R.string.mediaPane_shapeSquare, "M4 4h16v16H4z"),
    "rounded" to CardLook(R.string.mediaPane_shapeRounded, "M4 9a5 5 0 0 1 5-5h6a5 5 0 0 1 5 5v6a5 5 0 0 1-5 5H9a5 5 0 0 1-5-5z"),
    "circle" to CardLook(R.string.mediaPane_shapeCircle, "M2 12a10 10 0 1 0 20 0a10 10 0 1 0 -20 0"),
    "ring" to CardLook(R.string.mediaPane_shapeRing, "M2 12a10 10 0 1 0 20 0a10 10 0 1 0 -20 0 M7 12a5 5 0 1 0 10 0a5 5 0 1 0 -10 0"),
    "triangle" to CardLook(R.string.mediaPane_shapeTriangle, "M12 4l9 16H3z"),
    "pentagon" to CardLook(R.string.mediaPane_shapePentagon, "M12 2.5l9.5 6.9-3.6 11.1H6.1L2.5 9.4z"),
    "polygon" to CardLook(R.string.mediaPane_shapeHexagon, "M12 2l8.66 5v10L12 22l-8.66-5V7z"),
    "star" to CardLook(R.string.mediaPane_shapeStar, "M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01z"),
    "heart" to CardLook(R.string.mediaPane_shapeHeart, "M12 20s-8-4.5-8-11a4.5 4.5 0 0 1 8-2.8A4.5 4.5 0 0 1 20 9c0 6.5-8 11-8 11z"),
    "pill" to CardLook(R.string.mediaPane_shapePill, "M8 8h8a4 4 0 0 1 0 8H8a4 4 0 0 1 0-8z"),
    "parallelogram" to CardLook(R.string.mediaPane_shapeParallelogram, "M8 5h13l-5 14H3z"),
    "trapezoid" to CardLook(R.string.mediaPane_shapeTrapezoid, "M8 5h8l5 14H3z"),
    "line" to CardLook(R.string.mediaPane_shapeLine, "M3 12h18"),
    "arrow" to CardLook(R.string.mediaPane_shapeArrow, "M3 12h18 M15 6l6 6-6 6"),
    "double-arrow" to CardLook(R.string.mediaPane_shapeDoubleArrow, "M3 12h18 M9 6l-6 6 6 6 M15 6l6 6-6 6"),
)

/** What the lane calls a card: its name here, or its id for one this build has no name for. */
fun stickerName(context: Context, card: ShapeCard): String = LOOKS[card.id]?.label?.let(context::getString) ?: card.id

/**
 * The Stickers page: a search over every sticker's Russian and English
 * words, then a row of shelves - favourites (kept with a long press), the
 * moving Noto emoji ([Library.animated]), the engine's figures
 * (`shapes.list`) and the still picture stickers ([Library.stickers]) -
 * over a grid of the shelf's stickers. A figure is laid at the playhead as
 * a shape clip; a picture as an image, a moving one as its GIF, on a new
 * lane on top, a third of the frame wide. Either way it is selected.
 */
@OptIn(ExperimentalFoundationApi::class)
@Composable
fun StickersPanel(
    cards: List<ShapeCard>,
    onPick: (ShapeCard) -> Unit,
    onPickPicture: (Library.Sticker) -> Unit,
    onPickAnimated: (Library.Animated) -> Unit,
    onPickKlipy: (Klipy.Item) -> Unit,
    onClose: () -> Unit,
) {
    val context = LocalContext.current
    val shelves = remember { Library.stickers(context) }
    val moving = remember { Library.animated(context) }
    var favourites by remember { mutableStateOf(Library.favourites(context)) }
    var query by rememberSaveable { mutableStateOf("") }
    var shelf by rememberSaveable { mutableStateOf(moving.firstOrNull()?.let { "a:${it.id}" } ?: SHAPES) }
    val toggle = { key: String -> favourites = Library.toggleFavourite(context, key) }
    ToolPanel(stringResource(R.string.mediaPane_stickers), onClose = onClose, onConfirm = onClose, scroll = false) {
        val grid = Modifier.fillMaxWidth().height(300.dp).padding(top = Spacing.xs)
        val cell = GridCells.Adaptive(56.dp)
        val gap = Arrangement.spacedBy(Spacing.xs)
        val names = buildList {
            if (Klipy.enabled) add(KLIPY)
            if (favourites.isNotEmpty()) add(FAVOURITES)
            moving.forEach { add("a:${it.id}") }
            add(SHAPES)
            shelves.forEach { add("s:${it.id}") }
        }
        if (shelf !in names) shelf = names.first()
        val shapesName = stringResource(R.string.phoneStickers_shapes)
        val favouritesName = stringResource(R.string.phoneStickers_favourites)
        ChoiceChips(names, shelf, { id ->
            when {
                id == KLIPY -> "KLIPY"
                id == SHAPES -> shapesName
                id == FAVOURITES -> "\u2605 $favouritesName"
                id.startsWith("a:") -> "GIF \u00b7 " + moving.first { "a:${it.id}" == id }.name
                else -> shelves.first { "s:${it.id}" == id }.name
            }
        }) { shelf = it }
        if (shelf == KLIPY) {
            KlipyBrowser(onPickKlipy)
            return@ToolPanel
        }
        OutlinedTextField(
            value = query,
            onValueChange = { query = it },
            modifier = Modifier.fillMaxWidth().padding(top = Spacing.xs),
            singleLine = true,
            textStyle = ConcatType.body,
            leadingIcon = { ConcatIcon(ConcatIcons.Search, tint = ConcatColors.fgMuted, size = 18.dp) },
            placeholder = { Text(stringResource(R.string.phoneStickers_search), style = ConcatType.body) },
        )
        if (query.isNotBlank()) {
            val (found, still) = remember(query) { Library.search(context, query) }
            if (found.isEmpty() && still.isEmpty()) {
                PanelLabel(stringResource(R.string.phoneCatalogue_nothingMatches))
                return@ToolPanel
            }
            LazyVerticalGrid(cell, grid, horizontalArrangement = gap, verticalArrangement = gap) {
                items(found, key = { "a:${it.id}" }) { AnimatedTile(it, "a:${it.id}" in favourites, { onPickAnimated(it) }) { toggle("a:${it.id}") } }
                items(still, key = { "s:${it.asset}" }) { PictureSticker(it, "s:${it.asset}" in favourites, { onPickPicture(it) }) { toggle("s:${it.asset}") } }
            }
            return@ToolPanel
        }
        Text(
            stringResource(R.string.phoneStickers_hint),
            style = ConcatType.caption,
            color = ConcatColors.fgDim,
            maxLines = 1,
            overflow = androidx.compose.ui.text.style.TextOverflow.Ellipsis,
            modifier = Modifier.padding(top = Spacing.xs),
        )
        when {
            shelf == SHAPES -> {
                if (cards.isEmpty()) {
                    PanelLabel(stringResource(R.string.phoneStickers_none))
                    return@ToolPanel
                }
                LazyVerticalGrid(GridCells.Adaptive(64.dp), grid, horizontalArrangement = gap, verticalArrangement = gap) {
                    items(cards, key = { it.id }) { card -> StickerCard(card) { onPick(card) } }
                }
            }
            shelf == FAVOURITES -> {
                val allMoving = moving.flatMap { it.items }.filter { "a:${it.id}" in favourites }
                val allStill = shelves.flatMap { it.items }.filter { "s:${it.asset}" in favourites }
                LazyVerticalGrid(cell, grid, horizontalArrangement = gap, verticalArrangement = gap) {
                    items(allMoving, key = { "a:${it.id}" }) { AnimatedTile(it, true, { onPickAnimated(it) }) { toggle("a:${it.id}") } }
                    items(allStill, key = { "s:${it.asset}" }) { PictureSticker(it, true, { onPickPicture(it) }) { toggle("s:${it.asset}") } }
                }
            }
            shelf.startsWith("a:") -> {
                val items = moving.firstOrNull { "a:${it.id}" == shelf }?.items.orEmpty()
                LazyVerticalGrid(cell, grid, horizontalArrangement = gap, verticalArrangement = gap) {
                    items(items, key = { it.id }) { AnimatedTile(it, "a:${it.id}" in favourites, { onPickAnimated(it) }) { toggle("a:${it.id}") } }
                }
            }
            else -> {
                val items = shelves.firstOrNull { "s:${it.id}" == shelf }?.items.orEmpty()
                LazyVerticalGrid(cell, grid, horizontalArrangement = gap, verticalArrangement = gap) {
                    items(items, key = { it.asset }) { PictureSticker(it, "s:${it.asset}" in favourites, { onPickPicture(it) }) { toggle("s:${it.asset}") } }
                }
            }
        }
    }
}

private const val SHAPES = "shapes"
private const val FAVOURITES = "favourites"
private const val KLIPY = "klipy"

/**
 * KLIPY's shelves - GIFs, stickers, meme pictures, meme clips - with its
 * search ("Search KLIPY", as their terms ask), what is trending when the
 * box is empty, and the next page fetched as the grid nears its end. The
 * results are shown in the order and number KLIPY sends them.
 */
@Composable
private fun KlipyBrowser(onPick: (Klipy.Item) -> Unit) {
    val context = LocalContext.current
    var kind by rememberSaveable { mutableStateOf(Klipy.Kind.Gifs) }
    var query by rememberSaveable { mutableStateOf("") }
    var items by remember { mutableStateOf(emptyList<Klipy.Item>()) }
    var page by remember { mutableStateOf(1) }
    var hasNext by remember { mutableStateOf(false) }
    var loading by remember { mutableStateOf(false) }
    var error by remember { mutableStateOf<String?>(null) }
    val names = mapOf(
        Klipy.Kind.Gifs to stringResource(R.string.phoneStickers_klipyGifs),
        Klipy.Kind.Stickers to stringResource(R.string.mediaPane_stickers),
        Klipy.Kind.Memes to stringResource(R.string.phoneStickers_klipyMemes),
        Klipy.Kind.Clips to stringResource(R.string.phoneStickers_klipyClips),
    )
    val grid = rememberLazyGridState()
    // A new shelf or words: the first page, after a pause in the typing so
    // each letter is not a request of the hundred an hour a test key has.
    LaunchedEffect(kind, query) {
        if (query.isNotBlank()) kotlinx.coroutines.delay(700)
        loading = true
        error = null
        runCatching { Klipy.page(context, kind, query, 1) }
            .onSuccess { items = it.items; hasNext = it.hasNext; page = 1; grid.scrollToItem(0) }
            .onFailure { items = emptyList(); hasNext = false; error = it.message }
        loading = false
    }
    val nearEnd by remember {
        derivedStateOf { (grid.layoutInfo.visibleItemsInfo.lastOrNull()?.index ?: 0) >= items.size - 6 }
    }
    LaunchedEffect(nearEnd, hasNext, loading) {
        if (nearEnd && hasNext && !loading && items.isNotEmpty()) {
            loading = true
            runCatching { Klipy.page(context, kind, query, page + 1) }
                .onSuccess { more -> items = items + more.items; hasNext = more.hasNext; page += 1 }
                .onFailure { hasNext = false }
            loading = false
        }
    }
    Column {
        ChoiceChips(Klipy.Kind.entries.toList(), kind, { names.getValue(it) }) { kind = it }
        OutlinedTextField(
            value = query,
            onValueChange = { query = it },
            modifier = Modifier.fillMaxWidth().padding(top = Spacing.xs),
            singleLine = true,
            textStyle = ConcatType.body,
            leadingIcon = { ConcatIcon(ConcatIcons.Search, tint = ConcatColors.fgMuted, size = 18.dp) },
            placeholder = { Text("Search KLIPY", style = ConcatType.body) },
        )
        when {
            error != null -> PanelLabel(error ?: "")
            items.isEmpty() && loading -> PanelLabel(stringResource(R.string.phoneCommon_loading))
            items.isEmpty() -> PanelLabel(stringResource(R.string.phoneCatalogue_nothingMatches))
        }
        LazyVerticalGrid(
            GridCells.Adaptive(if (kind == Klipy.Kind.Stickers) 72.dp else 96.dp),
            Modifier.fillMaxWidth().height(260.dp).padding(top = Spacing.xs),
            state = grid,
            horizontalArrangement = Arrangement.spacedBy(Spacing.xs),
            verticalArrangement = Arrangement.spacedBy(Spacing.xs),
        ) {
            items(items, key = { "${it.kind}-${it.id}" }) { item -> KlipyTile(item) { onPick(item) } }
        }
    }
}

@Composable
private fun KlipyTile(item: Klipy.Item, onClick: () -> Unit) {
    val picture by produceState<androidx.compose.ui.graphics.ImageBitmap?>(null, item.id) {
        value = Klipy.thumb(item)?.asImageBitmap()
    }
    Box(
        Modifier.aspectRatio(if (item.kind == Klipy.Kind.Clips) 0.75f else 1f).clip(RoundedCornerShape(Radii.md))
            .background(ConcatColors.raised)
            .clickable(onClickLabel = stringResource(R.string.phoneStickers_add, item.title), onClick = onClick),
        contentAlignment = Alignment.Center,
    ) {
        picture?.let {
            Image(
                it,
                contentDescription = item.title,
                contentScale = if (item.kind == Klipy.Kind.Stickers) ContentScale.Fit else ContentScale.Crop,
                modifier = Modifier.fillMaxSize().padding(if (item.kind == Klipy.Kind.Stickers) 4.dp else 0.dp),
            )
        }
        if (item.kind == Klipy.Kind.Clips) {
            Text(
                "\u25B6 " + item.title,
                style = ConcatType.caption,
                color = Color.White,
                maxLines = 2,
                modifier = Modifier.align(Alignment.BottomStart).fillMaxWidth()
                    .background(Color.Black.copy(alpha = 0.55f)).padding(4.dp),
            )
        }
    }
}

/** A sticker's square: its picture, a star when kept, a tap to add and a long press to keep. */
@OptIn(ExperimentalFoundationApi::class)
@Composable
private fun StickerTile(
    picture: androidx.compose.ui.graphics.ImageBitmap?,
    label: String,
    favourite: Boolean,
    moving: Boolean,
    onClick: () -> Unit,
    onLongClick: () -> Unit,
) {
    Box(
        Modifier.size(56.dp).clip(RoundedCornerShape(Radii.md)).background(ConcatColors.raised)
            .combinedClickable(onClickLabel = stringResource(R.string.phoneStickers_add, label), onClick = onClick, onLongClick = onLongClick),
        contentAlignment = Alignment.Center,
    ) {
        if (picture != null) Image(picture, contentDescription = label, modifier = Modifier.fillMaxSize().padding(6.dp))
        if (moving) {
            Text(
                "GIF",
                style = ConcatType.caption.copy(fontSize = 8.sp),
                color = ConcatColors.onAccent,
                modifier = Modifier.align(Alignment.BottomEnd).padding(2.dp)
                    .clip(RoundedCornerShape(3.dp)).background(ConcatColors.accent).padding(horizontal = 3.dp),
            )
        }
        if (favourite) {
            Text("\u2605", style = ConcatType.caption, color = ConcatColors.accent, modifier = Modifier.align(Alignment.TopEnd).padding(2.dp))
        }
    }
}

@Composable
private fun AnimatedTile(sticker: Library.Animated, favourite: Boolean, onClick: () -> Unit, onLongClick: () -> Unit) {
    StickerTile(rememberStickerThumb(sticker.thumb), sticker.name.ifBlank { sticker.char }, favourite, true, onClick, onLongClick)
}

@Composable
private fun PictureSticker(sticker: Library.Sticker, favourite: Boolean, onClick: () -> Unit, onLongClick: () -> Unit) {
    StickerTile(rememberStickerThumb(sticker.asset), sticker.name.ifBlank { sticker.char }, favourite, false, onClick, onLongClick)
}

@Composable
private fun StickerCard(card: ShapeCard, onClick: () -> Unit) {
    val look = LOOKS[card.id]
    val path = remember(card.id) { look?.let { PathParser().parsePathString(it.path).toPath() } }
    val accent = ConcatColors.accent
    // A line or an arrow has no inside: it is drawn as the stroke it is.
    val outline = card.id == "line" || card.id == "arrow" || card.id == "double-arrow" || card.id == "ring"
    Column(
        Modifier.clip(RoundedCornerShape(Radii.md)).clickable(onClickLabel = stringResource(R.string.phoneStickers_add, stickerName(LocalContext.current, card)), onClick = onClick)
            .padding(Spacing.xs),
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        Box(
            Modifier.size(52.dp).clip(RoundedCornerShape(Radii.sm)).background(ConcatColors.raised),
            contentAlignment = Alignment.Center,
        ) {
            if (path != null) {
                Canvas(Modifier.size(34.dp)) {
                    // The paths are drawn on a 24-unit square, as an icon is.
                    scale(size.width / 24f, size.height / 24f, pivot = androidx.compose.ui.geometry.Offset.Zero) {
                        if (outline) {
                            drawPath(path, accent, style = Stroke(width = 2.4f, cap = StrokeCap.Round, join = StrokeJoin.Round))
                        } else {
                            drawPath(path, accent)
                        }
                    }
                }
            }
        }
        Text(
            stickerName(LocalContext.current, card),
            style = ConcatType.caption,
            color = ConcatColors.fg,
            maxLines = 1,
            textAlign = TextAlign.Center,
            modifier = Modifier.padding(top = 4.dp),
        )
    }
}
