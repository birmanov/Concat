// SPDX-License-Identifier: AGPL-3.0-or-later
// SPDX-FileCopyrightText: 2026 Jareer Abdullah and Concat contributors

package app.concat.editor.ui.editor

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.util.LruCache
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.State
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.produceState
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntSize
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.withContext
import kotlin.math.min
import kotlin.math.roundToInt

/**
 * The catalogue's previews, as the APK carries them (the concatPreviews
 * task): `previews/<id>.jpg`, a package's card, and `previews/<id>.reel.jpg`,
 * its reel - [REEL_FRAMES] square pictures left to right in one strip, the
 * effect running through its clip or the transition cutting from one shot
 * to the next. Read off the main thread and kept while there is room.
 */
object Previews {
    /** Pictures in a reel: concat_host::cards::REEL_FRAMES. */
    const val REEL_FRAMES = 16

    /** How long each picture of a reel shows: a loop a little over a second. */
    const val FRAME_MS = 70L

    /** What is not in the APK, so it is not looked for again. */
    private val absent = java.util.Collections.newSetFromMap(java.util.concurrent.ConcurrentHashMap<String, Boolean>())

    /** Decoded pictures by asset path, weighed by their bytes. */
    private val kept = object : LruCache<String, Bitmap>(32 * 1024 * 1024) {
        override fun sizeOf(key: String, value: Bitmap) = value.byteCount
    }

    fun card(id: String) = "previews/$id.jpg"

    fun reel(id: String) = "previews/$id.reel.jpg"

    /** The picture at [path], or null when the APK has none. JPEGs have no
     * alpha, so they are kept at sixteen bits a pixel: half the memory. */
    suspend fun load(context: Context, path: String): Bitmap? {
        kept.get(path)?.let { return it }
        if (path in absent) return null
        return withContext(Dispatchers.IO) {
            val bitmap = try {
                context.assets.open(path).use { stream ->
                    BitmapFactory.decodeStream(stream, null, BitmapFactory.Options().apply {
                        inPreferredConfig = Bitmap.Config.RGB_565
                    })
                }
            } catch (_: java.io.IOException) {
                null
            }
            if (bitmap == null) absent += path else kept.put(path, bitmap)
            bitmap
        }
    }
}

/** The picture at [path], once it is read; null until then, or when there is none. */
@Composable
fun rememberPreview(path: String): ImageBitmap? {
    val context = LocalContext.current
    val picture by produceState<ImageBitmap?>(null, path) {
        value = Previews.load(context.applicationContext, path)?.asImageBitmap()
    }
    return picture
}

/**
 * One clock for every reel on screen: they all turn over together, and a
 * reel reads it only while it draws, so a tick redraws the pictures and
 * recomposes nothing.
 */
@Composable
fun rememberReelClock(): State<Long> {
    val tick = remember { mutableLongStateOf(0L) }
    LaunchedEffect(Unit) {
        while (true) {
            delay(Previews.FRAME_MS)
            tick.longValue++
        }
    }
    return tick
}

/**
 * [reel] played: picture `clock % frames`, cropped to fill the space as a
 * centred square, the way the card itself is shown.
 */
@Composable
fun ReelPicture(reel: ImageBitmap, clock: State<Long>, modifier: Modifier = Modifier.fillMaxSize()) {
    Canvas(modifier) {
        val side = reel.height
        val frames = (reel.width / side).coerceAtLeast(1)
        val index = (clock.value % frames).toInt()
        // Cover: the largest centred square of the picture that fills the
        // space's shape.
        val aspect = size.width / size.height
        val (srcW, srcH) = if (aspect >= 1f) side to (side / aspect).roundToInt() else (side * aspect).roundToInt() to side
        val srcX = index * side + (side - min(srcW, side)) / 2
        val srcY = (side - min(srcH, side)) / 2
        drawImage(
            image = reel,
            srcOffset = IntOffset(srcX, srcY),
            srcSize = IntSize(min(srcW, side), min(srcH, side)),
            dstSize = IntSize(size.width.roundToInt(), size.height.roundToInt()),
        )
    }
}
