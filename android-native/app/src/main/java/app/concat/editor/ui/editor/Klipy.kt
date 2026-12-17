// SPDX-License-Identifier: AGPL-3.0-or-later

package app.concat.editor.ui.editor

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.util.Base64
import android.util.LruCache
import app.concat.editor.BuildConfig
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.io.File
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder
import java.util.UUID

/**
 * KLIPY (https://klipy.com): GIFs, stickers, meme pictures and meme clips,
 * searched and browsed from the phone itself with the key the build was
 * given (local.properties' `klipy.key`).
 *
 * Their terms, kept here: requests go from the phone, the results are
 * shown in the order and number they come, the media is loaded from the
 * URLs given, and the search box reads "Search KLIPY". A picked item is
 * fetched into the project's media folder, as the engine reads files.
 */
object Klipy {
    /** A shelf of KLIPY's: its path in the API and what the item is put in the video as. */
    enum class Kind(val path: String) { Gifs("gifs"), Stickers("stickers"), Memes("static-memes"), Clips("clips") }

    data class Item(
        val id: String,
        val kind: Kind,
        val title: String,
        /** A still picture for the grid; null for a clip, which has only [blur]. */
        val thumb: String?,
        /** The file the video gets. */
        val file: String,
        val extension: String,
        val width: Int,
        val height: Int,
        val blur: String?,
    )

    data class Page(val items: List<Item>, val hasNext: Boolean)

    val enabled get() = BuildConfig.KLIPY_KEY.isNotBlank()

    private const val BASE = "https://api.klipy.com/api/v1/"

    /** The same anonymous id for this phone every time, as KLIPY asks for. */
    private fun customer(context: Context): String {
        val prefs = context.getSharedPreferences("library", Context.MODE_PRIVATE)
        return prefs.getString("klipyCustomer", null) ?: UUID.randomUUID().toString().also {
            prefs.edit().putString("klipyCustomer", it).apply()
        }
    }

    /** One page of [kind]: what is trending, or what [query] finds. */
    suspend fun page(context: Context, kind: Kind, query: String, page: Int): Page = withContext(Dispatchers.IO) {
        val q = query.trim()
        val action = if (q.isEmpty()) "trending" else "search"
        val params = buildString {
            append("page=").append(page)
            append("&per_page=24")
            append("&customer_id=").append(URLEncoder.encode(customer(context), "UTF-8"))
            append("&locale=").append(java.util.Locale.getDefault().language.ifBlank { "en" })
            append("&content_filter=medium")
            if (q.isNotEmpty()) append("&q=").append(URLEncoder.encode(q, "UTF-8"))
        }
        val json = JSONObject(fetchText("$BASE${BuildConfig.KLIPY_KEY}/${kind.path}/$action?$params"))
        if (!json.optBoolean("result")) throw IOException(json.optJSONObject("errors")?.toString() ?: "KLIPY")
        val data = json.getJSONObject("data")
        val list = data.optJSONArray("data")
        val items = (0 until (list?.length() ?: 0)).mapNotNull { i -> parse(kind, list!!.getJSONObject(i)) }
        Page(items, data.optBoolean("has_next"))
    }

    private fun parse(kind: Kind, it: JSONObject): Item? {
        val id = it.opt("id")?.toString() ?: return null
        val title = it.optString("title")
        val blur = it.optString("blur_preview").takeIf { b -> b.startsWith("data:") }
        val file = it.optJSONObject("file") ?: return null
        if (kind == Kind.Clips) {
            val mp4 = file.optString("mp4").takeIf { u -> u.startsWith("http") } ?: return null
            val meta = it.optJSONObject("file_meta")?.optJSONObject("mp4")
            return Item(id, kind, title, null, mp4, "mp4", meta?.optInt("width") ?: 0, meta?.optInt("height") ?: 0, blur)
        }
        fun url(size: String, format: String) = file.optJSONObject(size)?.optJSONObject(format)
        // The grid's picture: a still, small one.
        val thumb = (url("sm", "jpg") ?: url("sm", "png") ?: url("xs", "png") ?: url("sm", "webp"))?.optString("url")
        // What the video gets: moving GIFs as MP4 (small, with no edge to keep),
        // stickers as GIF (they keep their see-through ground), memes as PNG.
        val (picked, extension) = when (kind) {
            Kind.Gifs -> (url("hd", "mp4") ?: url("md", "mp4"))?.let { f -> f to "mp4" } ?: (url("hd", "gif")?.let { f -> f to "gif" } ?: return null)
            Kind.Stickers -> (url("hd", "gif") ?: url("md", "gif"))?.let { f -> f to "gif" } ?: (url("hd", "png")?.let { f -> f to "png" } ?: return null)
            else -> (url("hd", "png") ?: url("md", "png"))?.let { f -> f to "png" } ?: return null
        }
        return Item(id, kind, title, thumb, picked.optString("url"), extension, picked.optInt("width"), picked.optInt("height"), blur)
    }

    private fun open(url: String): HttpURLConnection = (URL(url).openConnection() as HttpURLConnection).apply {
        connectTimeout = 15_000
        readTimeout = 30_000
    }

    private fun fetchText(url: String): String {
        val connection = open(url)
        try {
            val code = connection.responseCode
            val stream = if (code in 200..299) connection.inputStream else connection.errorStream
            val text = stream?.bufferedReader(Charsets.UTF_8)?.use { it.readText() }.orEmpty()
            if (code == 429) throw IOException("KLIPY: too many requests, try again in an hour")
            if (code !in 200..299) throw IOException("KLIPY: HTTP $code")
            return text
        } finally {
            connection.disconnect()
        }
    }

    private val thumbs = object : LruCache<String, Bitmap>(24 * 1024 * 1024) {
        override fun sizeOf(key: String, value: Bitmap) = value.byteCount
    }

    /** The item's grid picture: its still, or for a clip the tiny blurred frame KLIPY sends along. */
    suspend fun thumb(item: Item): Bitmap? {
        val key = item.thumb ?: item.blur ?: return null
        thumbs.get(key)?.let { return it }
        return withContext(Dispatchers.IO) {
            runCatching {
                if (item.thumb != null) {
                    val connection = open(item.thumb)
                    try {
                        connection.inputStream.use { BitmapFactory.decodeStream(it) }
                    } finally {
                        connection.disconnect()
                    }
                } else {
                    // A clip has no still: a frame from early in its MP4, read from
                    // KLIPY's URL; the blurred frame they send along if that fails.
                    frame(item.file) ?: run {
                        val bytes = Base64.decode(key.substringAfter(","), Base64.DEFAULT)
                        BitmapFactory.decodeByteArray(bytes, 0, bytes.size)
                    }
                }
            }.getOrNull()?.also { thumbs.put(key, it) }
        }
    }

    private fun frame(url: String): Bitmap? {
        val retriever = android.media.MediaMetadataRetriever()
        return try {
            retriever.setDataSource(url, emptyMap())
            val frame = retriever.getFrameAtTime(500_000, android.media.MediaMetadataRetriever.OPTION_CLOSEST_SYNC) ?: return null
            val width = 240
            Bitmap.createScaledBitmap(frame, width, (frame.height * width / frame.width.coerceAtLeast(1)).coerceAtLeast(1), true)
                .also { if (it !== frame) frame.recycle() }
        } catch (_: Exception) {
            null
        } finally {
            runCatching { retriever.release() }
        }
    }

    /** The picked item as a file in the project's media folder, fetched once. */
    suspend fun download(mediaDir: File, item: Item): File = withContext(Dispatchers.IO) {
        val target = File(File(mediaDir, "klipy"), "${item.kind.path}-${item.id}.${item.extension}")
        if (!target.isFile || target.length() == 0L) {
            target.parentFile?.mkdirs()
            val partial = File(target.path + ".part")
            val connection = open(item.file)
            try {
                if (connection.responseCode !in 200..299) throw IOException("KLIPY: HTTP ${connection.responseCode}")
                connection.inputStream.use { input -> partial.outputStream().use { input.copyTo(it) } }
            } finally {
                connection.disconnect()
            }
            partial.renameTo(target)
        }
        target
    }
}
