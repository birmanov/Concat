// SPDX-License-Identifier: AGPL-3.0-or-later

package app.concat.editor.ui.editor

import android.media.MediaPlayer
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import app.concat.editor.R
import app.concat.editor.ui.components.IconAction
import app.concat.editor.ui.components.PanelLabel
import app.concat.editor.ui.components.ToolPanel
import app.concat.editor.ui.icons.ConcatIcons
import app.concat.editor.ui.theme.ConcatColors
import app.concat.editor.ui.theme.ConcatType
import app.concat.editor.ui.theme.Radii
import app.concat.editor.ui.theme.Spacing

/**
 * The sound effects the APK carries ([Library.sounds]), a shelf at a time:
 * a tap on a row plays it (a second tap stops it), the plus lays it at the
 * playhead on a lane of its own.
 */
@Composable
fun SoundsPanel(onAdd: (Library.Sound) -> Unit, onClose: () -> Unit) {
    val context = LocalContext.current
    val shelves = remember { Library.sounds(context) }
    var shelf by rememberSaveable { mutableStateOf(shelves.firstOrNull()?.id ?: "") }
    var playing by remember { mutableStateOf<String?>(null) }
    val player = remember { arrayOfNulls<MediaPlayer>(1) }

    fun stop() {
        player[0]?.run { runCatching { stop() }; release() }
        player[0] = null
        playing = null
    }

    fun play(sound: Library.Sound) {
        stop()
        val fd = runCatching { context.assets.openFd(sound.asset) }.getOrNull() ?: return
        val next = MediaPlayer()
        runCatching {
            fd.use { next.setDataSource(it.fileDescriptor, it.startOffset, it.length) }
            next.setOnCompletionListener { if (player[0] === it) stop() }
            next.prepare()
            next.start()
            player[0] = next
            playing = sound.asset
        }.onFailure { next.release() }
    }

    DisposableEffect(Unit) { onDispose { stop() } }

    ToolPanel(stringResource(R.string.phoneSounds_title), onClose = onClose, onConfirm = onClose, scroll = false) {
        if (shelves.isEmpty()) {
            PanelLabel(stringResource(R.string.phoneStickers_none))
            return@ToolPanel
        }
        ChoiceChips(shelves.map { it.id }, shelf, { id -> shelves.first { it.id == id }.name }) { shelf = it; stop() }
        val items = shelves.firstOrNull { it.id == shelf }?.items.orEmpty()
        LazyColumn(Modifier.fillMaxWidth().height(232.dp).padding(top = Spacing.xs), verticalArrangement = Arrangement.spacedBy(4.dp)) {
            items(items, key = { it.asset }) { sound ->
                val on = playing == sound.asset
                Row(
                    Modifier.fillMaxWidth().clip(RoundedCornerShape(Radii.md))
                        .background(if (on) ConcatColors.accentSoft else ConcatColors.raised)
                        .clickable(onClickLabel = stringResource(R.string.phoneSounds_play, sound.name)) { if (on) stop() else play(sound) }
                        .padding(start = Spacing.xs),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    IconAction(
                        if (on) ConcatIcons.Stop else ConcatIcons.Play,
                        if (on) stringResource(R.string.phoneSounds_stop) else stringResource(R.string.phoneSounds_play, sound.name),
                        { if (on) stop() else play(sound) },
                        tint = if (on) ConcatColors.accent else ConcatColors.fg,
                        size = 18.dp,
                        box = 36.dp,
                    )
                    Column(Modifier.weight(1f).padding(horizontal = Spacing.xs)) {
                        Text(sound.name, style = ConcatType.body, color = ConcatColors.fg, maxLines = 1)
                        Text("%.1f с".format(sound.seconds).replace(" с", if (java.util.Locale.getDefault().language == "ru") " с" else " s"), style = ConcatType.caption, color = ConcatColors.fgMuted)
                    }
                    IconAction(
                        ConcatIcons.Plus,
                        stringResource(R.string.phoneSounds_add, sound.name),
                        { stop(); onAdd(sound) },
                        tint = ConcatColors.accent,
                        size = 20.dp,
                        box = 44.dp,
                    )
                }
            }
        }
    }
}
