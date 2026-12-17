// SPDX-License-Identifier: AGPL-3.0-or-later

package app.concat.editor.ui.editor

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.util.LruCache
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.produceState
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.platform.LocalContext
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.io.File
import java.util.Locale

/**
 * The content the APK carries beside the engine's own: picture stickers
 * (assets/stickers, Noto Emoji) and sound effects (assets/sounds, made by
 * Concat), each shelf described by a JSON manifest in its folder.
 */
object Library {
    data class Sticker(val id: String, val char: String, val asset: String)
    data class StickerShelf(val id: String, val name: String, val items: List<Sticker>)
    data class Sound(val id: String, val name: String, val seconds: Double, val asset: String)
    data class SoundShelf(val id: String, val name: String, val items: List<Sound>)

    /**
     * One of the window's built-in text looks (src/crates/concat/text-presets),
     * as the APK carries it: the title's [style] with the words left to the
     * user, how far below the middle it sits, and a card painted by
     * concat-text (assets/textstyles/<id>.png).
     */
    data class TextLook(val id: String, val name: String, val style: JSONObject, val offsetY: Double) {
        val card get() = "textstyles/$id.png"
    }

    @Volatile private var looks: List<TextLook>? = null

    fun textLooks(context: Context): List<TextLook> = looks ?: run {
        val json = manifest(context, "textstyles/styles.json") ?: return emptyList()
        val list = json.getJSONArray("styles").let { all ->
            (0 until all.length()).map { i ->
                val item = all.getJSONObject(i)
                TextLook(item.getString("id"), item.getString("name"), item.getJSONObject("style"), item.optDouble("offsetY", 0.0))
            }
        }
        looks = list
        list
    }

    @Volatile private var stickers: List<StickerShelf>? = null
    @Volatile private var sounds: List<SoundShelf>? = null

    private fun russian() = Locale.getDefault().language == "ru"

    private fun manifest(context: Context, asset: String): JSONObject? = runCatching {
        JSONObject(context.assets.open(asset).bufferedReader(Charsets.UTF_8).use { it.readText() })
    }.getOrNull()

    fun stickers(context: Context): List<StickerShelf> = stickers ?: run {
        val json = manifest(context, "stickers/stickers.json") ?: return emptyList()
        val shelves = json.getJSONArray("categories").let { cats ->
            (0 until cats.length()).map { i ->
                val cat = cats.getJSONObject(i)
                val id = cat.getString("id")
                val items = cat.getJSONArray("items").let { list ->
                    (0 until list.length()).map { j ->
                        val item = list.getJSONObject(j)
                        Sticker(item.getString("id"), item.optString("char"), "stickers/$id/${item.getString("id")}.png")
                    }
                }
                StickerShelf(id, cat.getString(if (russian()) "ru" else "en"), items)
            }
        }
        stickers = shelves
        shelves
    }

    fun sounds(context: Context): List<SoundShelf> = sounds ?: run {
        val json = manifest(context, "sounds/sounds.json") ?: return emptyList()
        val lang = if (russian()) "ru" else "en"
        val all = json.getJSONArray("sounds").let { list ->
            (0 until list.length()).map { list.getJSONObject(it) }
        }
        val shelves = json.getJSONArray("categories").let { cats ->
            (0 until cats.length()).map { i ->
                val cat = cats.getJSONObject(i)
                val id = cat.getString("id")
                val items = all.filter { it.getString("category") == id }.map {
                    Sound(it.getString("id"), it.getString(lang), it.optDouble("seconds"), "sounds/$id/${it.getString("id")}.m4a")
                }
                SoundShelf(id, cat.getString(lang), items)
            }
        }
        sounds = shelves
        shelves
    }

    /**
     * The asset as a file the engine can read, copied out once into the
     * app's media folder and the same file every time after, so a sticker
     * or a sound used twice is one file in the project's bin.
     */
    suspend fun file(context: Context, mediaDir: File, asset: String): File = withContext(Dispatchers.IO) {
        val target = File(File(mediaDir, "library"), asset.replace('/', '-'))
        if (!target.isFile || target.length() == 0L) {
            target.parentFile?.mkdirs()
            val partial = File(target.path + ".part")
            context.assets.open(asset).use { input -> partial.outputStream().use { input.copyTo(it) } }
            partial.renameTo(target)
        }
        target
    }

    private val thumbs = object : LruCache<String, Bitmap>(16 * 1024 * 1024) {
        override fun sizeOf(key: String, value: Bitmap) = value.byteCount
    }

    /** A sticker's picture at a quarter of its 512 px, with its transparency. */
    suspend fun thumb(context: Context, asset: String): Bitmap? {
        thumbs.get(asset)?.let { return it }
        return withContext(Dispatchers.IO) {
            runCatching {
                context.assets.open(asset).use {
                    BitmapFactory.decodeStream(it, null, BitmapFactory.Options().apply { inSampleSize = 4 })
                }
            }.getOrNull()?.also { thumbs.put(asset, it) }
        }
    }
}

@Composable
fun rememberStickerThumb(asset: String): ImageBitmap? {
    val context = LocalContext.current
    val picture by produceState<ImageBitmap?>(null, asset) { value = Library.thumb(context, asset)?.asImageBitmap() }
    return picture
}
