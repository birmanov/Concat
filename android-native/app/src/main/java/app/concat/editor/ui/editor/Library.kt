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
    /** A still picture sticker; [name] and [words] are what a search matches. */
    data class Sticker(val id: String, val char: String, val asset: String, val name: String = "", val words: String = "")

    /**
     * One of the Noto animated emoji (Google, CC BY 4.0): a small still
     * [thumb] the APK carries, and the moving GIF fetched from Google's
     * font CDN the first time it is used.
     */
    data class Animated(val id: String, val char: String, val category: String, val name: String, val words: String) {
        val thumb get() = "stickers/animated/$id.webp"
        val url get() = "https://fonts.gstatic.com/s/e/notoemoji/latest/$id/512.gif"
    }
    data class AnimatedShelf(val id: String, val name: String, val items: List<Animated>)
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
                val name = item.optString("ru").takeIf { russian() && it.isNotBlank() } ?: item.getString("name")
                TextLook(item.getString("id"), name, item.getJSONObject("style"), item.optDouble("offsetY", 0.0))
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
                        Sticker(item.getString("id"), item.optString("char"), "stickers/$id/${item.getString("id")}.png", item.optString("ru"), item.optString("words"))
                    }
                }
                StickerShelf(id, cat.getString(if (russian()) "ru" else "en"), items)
            }
        }
        stickers = shelves
        shelves
    }

    @Volatile private var animated: List<AnimatedShelf>? = null

    fun animated(context: Context): List<AnimatedShelf> = animated ?: run {
        val json = manifest(context, "stickers/animated.json") ?: return emptyList()
        val all = json.getJSONArray("items").let { list ->
            (0 until list.length()).map { i ->
                val it = list.getJSONObject(i)
                Animated(it.getString("id"), it.optString("char"), it.getString("cat"), it.optString("ru"), it.optString("words"))
            }
        }
        val shelves = json.getJSONArray("categories").let { cats ->
            (0 until cats.length()).map { i ->
                val cat = cats.getJSONObject(i)
                val id = cat.getString("id")
                AnimatedShelf(id, cat.getString(if (russian()) "ru" else "en"), all.filter { it.category == id })
            }
        }
        animated = shelves
        shelves
    }

    /** Every sticker whose name or words hold each word of [query]: moving ones first. */
    fun search(context: Context, query: String): Pair<List<Animated>, List<Sticker>> {
        val parts = query.lowercase(Locale.getDefault()).split(' ').filter { it.isNotBlank() }
        if (parts.isEmpty()) return emptyList<Animated>() to emptyList()
        fun hit(name: String, words: String, char: String) =
            parts.all { part -> name.lowercase().contains(part) || words.contains(part) || char == part }
        val moving = animated(context).flatMap { it.items }.filter { hit(it.name, it.words, it.char) }
        val still = stickers(context).flatMap { it.items }.filter { hit(it.name, it.words, it.char) }
        return moving to still
    }

    private fun prefs(context: Context) = context.getSharedPreferences("library", Context.MODE_PRIVATE)

    /** The stickers kept with a long press: "a:<id>" for a moving one, "s:<asset>" for a still. */
    fun favourites(context: Context): Set<String> = prefs(context).getStringSet("stickerFavourites", emptySet()).orEmpty()

    fun toggleFavourite(context: Context, key: String): Set<String> {
        val now = favourites(context).toMutableSet().apply { if (!add(key)) remove(key) }
        prefs(context).edit().putStringSet("stickerFavourites", now).apply()
        return now
    }

    /**
     * The moving sticker as a GIF the engine can read: fetched from
     * Google's font CDN once, then the same file every time after.
     */
    suspend fun download(mediaDir: File, sticker: Animated): File = withContext(Dispatchers.IO) {
        val target = File(File(mediaDir, "library"), "animated-${sticker.id}.gif")
        if (!target.isFile || target.length() == 0L) {
            target.parentFile?.mkdirs()
            val partial = File(target.path + ".part")
            val connection = java.net.URL(sticker.url).openConnection() as java.net.HttpURLConnection
            connection.connectTimeout = 15_000
            connection.readTimeout = 30_000
            try {
                if (connection.responseCode != 200) throw java.io.IOException("HTTP ${connection.responseCode}")
                connection.inputStream.use { input -> partial.outputStream().use { input.copyTo(it) } }
            } finally {
                connection.disconnect()
            }
            partial.renameTo(target)
        }
        target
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

    /** A sticker's picture at a quarter of its 512 px (a WebP thumb whole), with its transparency. */
    suspend fun thumb(context: Context, asset: String): Bitmap? {
        val sample = if (asset.endsWith(".webp")) 1 else 4
        thumbs.get(asset)?.let { return it }
        return withContext(Dispatchers.IO) {
            runCatching {
                context.assets.open(asset).use {
                    BitmapFactory.decodeStream(it, null, BitmapFactory.Options().apply { inSampleSize = sample })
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
