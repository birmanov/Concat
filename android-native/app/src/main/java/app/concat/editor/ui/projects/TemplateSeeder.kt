// SPDX-License-Identifier: AGPL-3.0-or-later

package app.concat.editor.ui.projects

import android.content.Context
import android.util.Log
import app.concat.editor.ConcatApplication
import app.concat.editor.api.AppliedEffect
import app.concat.editor.api.Commands
import app.concat.editor.api.ConcatApi
import app.concat.editor.api.ProjectView
import app.concat.editor.ui.editor.Library
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.io.File
import java.util.Locale

/**
 * The templates a fresh install starts with. The engine has none of its
 * own - a template is a project someone saved - so on first use of the
 * gallery the app makes each one here, through the same API the editor
 * uses: a vertical project of placeholder pictures over a blurred fill,
 * a look on every clip, transitions on the cuts, a title in one of the
 * built-in text looks and a beat from the sound library under it all,
 * then `template.save` and a poster from the cover. The project it was
 * made in is thrown away.
 */
object TemplateSeeder {
    private const val TAG = "concat-templates"
    private const val PREFS = "library"
    /** Bumped when the set changes, so a phone that has the old set gets the new one. */
    private const val EDITION = 2
    private val lock = Mutex()

    private class Spec(
        val ru: String,
        val en: String,
        val slots: List<Double>,
        val looks: List<String>,
        val transition: String,
        val titleRu: String,
        val titleEn: String,
        val textLook: String,
        val music: String,
    )

    private val SPECS = listOf(
        Spec("Влог", "Vlog", listOf(2.5, 2.0, 2.0, 2.5), listOf("concat.fresh"), "concat.whip-pan", "Мой день", "My day", "concat.handwritten", "sounds/music/beat-lofi.m4a"),
        Spec("Путешествие", "Travel", listOf(2.2, 2.0, 2.0, 2.0, 2.4), listOf("concat.golden-hour"), "concat.zoom-transition", "ПУТЕШЕСТВИЕ", "TRAVEL", "concat.poster", "sounds/music/beat-pop.m4a"),
        Spec("День рождения", "Birthday", listOf(2.2, 2.0, 2.0, 2.6), listOf("concat.vivid", "concat.light-leak"), "concat.flash-transition", "С днём рождения!", "Happy birthday!", "concat.candy", "sounds/music/beat-pop.m4a"),
        Spec("Ретро VHS", "Retro VHS", listOf(2.5, 2.5, 3.0), listOf("concat.vhs", "concat.vhs-tracking"), "concat.glitch-transition", "1998", "1998", "concat.retro", "sounds/music/beat-lofi.m4a"),
        Spec("Энергия", "Energy", listOf(1.2, 1.2, 1.2, 1.2, 1.2, 1.6), listOf("concat.contrast-pop", "concat.zoom-pulse"), "concat.rgb-split-wipe", "GO!", "GO!", "concat.impact", "sounds/music/beat-trap.m4a"),
        Spec("Любовь", "Love", listOf(2.5, 2.5, 2.5, 3.0), listOf("concat.rosy", "concat.glow"), "concat.blur-dissolve", "Люблю тебя", "Love you", "concat.handwritten", "sounds/music/beat-lofi.m4a"),
        Spec("Кино", "Cinema", listOf(3.0, 3.0, 3.5), listOf("concat.teal-orange", "concat.film-grain", "concat.vignette"), "concat.fade-black", "Фильм", "The film", "concat.editorial", "sounds/music/jingle-mystery.m4a"),
        Spec("Неон", "Neon", listOf(2.0, 2.0, 2.0, 2.5), listOf("concat.cyberpunk", "concat.glow"), "concat.glitch-warp", "НЕОН", "NEON", "concat.atomic", "sounds/music/beat-trap.m4a"),
        Spec("Воспоминания", "Memories", listOf(3.0, 3.0, 3.5), listOf("concat.noir", "concat.old-film"), "concat.dissolve", "Воспоминания", "Memories", "concat.editorial", "sounds/music/jingle-sad.m4a"),
        Spec("Сторис", "Story", listOf(2.5, 2.5, 3.0), listOf("concat.natural"), "concat.slide", "Имя — Подпись", "Name — Title", "concat.lower-third", "sounds/music/beat-pop.m4a"),
        Spec("Утро", "Morning", listOf(2.5, 2.5, 3.0), listOf("concat.fresh", "concat.light-leak"), "concat.dissolve", "Доброе утро", "Good morning", "concat.friendly", "sounds/music/beat-lofi.m4a"),
        Spec("Спорт", "Sport", List(6) { 1.0 } + 1.5, listOf("concat.contrast-pop", "concat.shake"), "concat.whip-pan", "СПОРТ", "SPORT", "concat.impact", "sounds/music/beat-trap.m4a"),
        Spec("Еда", "Food", listOf(2.0, 2.0, 2.0, 2.5), listOf("concat.delicious"), "concat.slide", "Вкусно!", "Yummy!", "concat.diner", "sounds/music/beat-pop.m4a"),
        Spec("Город", "City", listOf(2.0, 2.0, 2.0, 2.5), listOf("concat.city-lights"), "concat.push", "ГОРОД", "CITY", "concat.poster", "sounds/music/beat-trap.m4a"),
        Spec("Природа", "Nature", listOf(3.0, 3.0, 3.0), listOf("concat.landscape-pop"), "concat.blur-dissolve", "Природа", "Nature", "concat.editorial", "sounds/music/beat-lofi.m4a"),
        Spec("Лето", "Summer", listOf(2.0, 2.0, 2.0, 2.5), listOf("concat.tropical"), "concat.zoom-transition", "Лето", "Summer", "concat.retro", "sounds/music/beat-pop.m4a"),
        Spec("Зима", "Winter", listOf(2.5, 2.5, 3.0), listOf("concat.winter-cool"), "concat.dissolve", "Зима", "Winter", "concat.hairline", "sounds/music/jingle-mystery.m4a"),
        Spec("Осень", "Autumn", listOf(2.5, 2.5, 3.0), listOf("concat.autumn"), "concat.fade-white", "Осень", "Autumn", "concat.handwritten", "sounds/music/beat-lofi.m4a"),
        Spec("Свадьба", "Wedding", listOf(3.0, 3.0, 3.0, 3.5), listOf("concat.soft-light", "concat.glow"), "concat.fade-white", "Навсегда", "Forever", "concat.editorial", "sounds/music/beat-lofi.m4a"),
        Spec("Ночь", "Night", listOf(2.0, 2.0, 2.5), listOf("concat.night"), "concat.glitch-transition", "НОЧЬ", "NIGHT", "concat.tech", "sounds/music/beat-trap.m4a"),
        Spec("Мультик", "Cartoon", listOf(2.0, 2.0, 2.5), listOf("concat.retro-cartoon"), "concat.iris", "Вау!", "Wow!", "concat.comic", "sounds/music/beat-pop.m4a"),
        Spec("Вечеринка", "Party", List(5) { 1.2 } + 1.6, listOf("concat.neon", "concat.strobe"), "concat.flash-transition", "PARTY", "PARTY", "concat.block", "sounds/music/beat-trap.m4a"),
        Spec("Super 8", "Super 8", listOf(2.5, 2.5, 3.0), listOf("concat.super-8", "concat.old-film"), "concat.film-burn", "Super 8", "Super 8", "concat.western", "sounds/music/beat-lofi.m4a"),
        Spec("Мечты", "Dreamy", listOf(3.0, 3.0, 3.0), listOf("concat.dreamy", "concat.halation"), "concat.blur-dissolve", "Мечты", "Dreams", "concat.handwritten", "sounds/music/jingle-mystery.m4a"),
        Spec("Минимализм", "Minimal", listOf(2.5, 2.5, 2.5), listOf("concat.clean"), "concat.linear-wipe", "Просто.", "Simple.", "concat.clean", "sounds/music/beat-lofi.m4a"),
        Spec("Новости", "News", listOf(3.0, 3.0, 3.0), listOf("concat.natural"), "concat.push", "НОВОСТИ", "NEWS", "concat.lower-third", "sounds/music/beat-pop.m4a"),
        Spec("Новинка", "New product", listOf(2.0, 2.0, 2.0, 2.5), listOf("concat.vibrance"), "concat.zoom-transition", "НОВИНКА", "NEW", "concat.bold-caption", "sounds/music/beat-pop.m4a"),
        Spec("До и после", "Before and after", listOf(2.5, 2.5), listOf("concat.natural"), "concat.linear-wipe", "До → После", "Before → After", "concat.block", "sounds/music/beat-pop.m4a"),
        Spec("Глитч", "Glitch", List(4) { 1.5 }, listOf("concat.glitch", "concat.rgb-flash"), "concat.glitch-warp", "ERROR", "ERROR", "concat.pixel", "sounds/music/beat-trap.m4a"),
        Spec("Комикс", "Comic", listOf(2.0, 2.0, 2.0), listOf("concat.halftone", "concat.posterize"), "concat.page-curl", "БАМ!", "BAM!", "concat.comic", "sounds/music/beat-pop.m4a"),
        Spec("Ностальгия", "Nostalgia", listOf(3.0, 3.0, 3.0), listOf("concat.instant-print", "concat.film-grain"), "concat.dissolve", "Помнишь?", "Remember?", "concat.editorial", "sounds/music/jingle-sad.m4a"),
        Spec("Тренировка", "Workout", List(4) { 1.5 } + 2.0, listOf("concat.contrast-pop", "concat.zoom-pulse"), "concat.whip-pan", "ТРЕНИРОВКА", "WORKOUT", "concat.impact", "sounds/music/beat-trap.m4a"),
        Spec("Питомцы", "Pets", listOf(2.0, 2.0, 2.0, 2.5), listOf("concat.warm"), "concat.cube", "Мой питомец", "My pet", "concat.cartoon", "sounds/music/beat-pop.m4a"),
        Spec("Детство", "Kids", listOf(2.0, 2.0, 2.0, 2.5), listOf("concat.vivid"), "concat.doors", "Детство", "Childhood", "concat.candy", "sounds/music/jingle-happy.m4a"),
        Spec("Клип", "Music video", List(6) { 1.5 }, listOf("concat.duotone"), "concat.ripple", "LIVE", "LIVE", "concat.tech", "sounds/music/beat-trap.m4a"),
        Spec("Пляж", "Beach", listOf(2.5, 2.5, 3.0), listOf("concat.tropical", "concat.light-leak"), "concat.swirl", "Пляж", "Beach", "concat.retro", "sounds/music/beat-pop.m4a"),
        Spec("Праздник", "Holiday", listOf(2.0, 2.0, 2.0, 2.5), listOf("concat.golden-hour", "concat.glow"), "concat.mosaic", "С праздником!", "Happy holidays!", "concat.candy", "sounds/music/jingle-happy.m4a"),
        Spec("Немое кино", "Silent film", listOf(3.0, 3.0, 3.0), listOf("concat.mono", "concat.old-film", "concat.vignette"), "concat.clock-wipe", "Немое кино", "Silent film", "concat.blackletter", "sounds/music/jingle-mystery.m4a"),
        Spec("Моя неделя", "My week", List(7) { 1.5 }, listOf("concat.fresh"), "concat.slide", "Моя неделя", "My week", "concat.friendly", "sounds/music/beat-pop.m4a"),
        Spec("Цитата", "Quote", listOf(4.0, 4.0), listOf("concat.moody", "concat.vignette"), "concat.dissolve", "«Мечтай»", "“Dream”", "concat.editorial", "sounds/music/beat-lofi.m4a"),
    )

    /** Makes the starting templates once per [EDITION]; true when any were made now. */
    suspend fun seed(context: Context): Boolean = lock.withLock {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        if (prefs.getInt("templatesSeeded", 0) >= EDITION) return false
        val app = context.applicationContext as ConcatApplication
        val api = app.api
        val russian = Locale.getDefault().language == "ru"
        val have = runCatching { api.templates().map { it.name }.toSet() }.getOrDefault(emptySet())
        val scratch = File(context.cacheDir, "template-seed")
        var made = 0
        for (spec in SPECS) {
            val name = if (russian) spec.ru else spec.en
            if (name in have) continue
            withContext(Dispatchers.IO) { scratch.deleteRecursively(); scratch.mkdirs() }
            var project: String? = null
            try {
                project = api.createProject(scratch.path, name, 1080, 1920, 30)
                build(context, app, api, project, spec, russian)
                api.save(project)
                val card = api.saveTemplate(project, name)
                // The poster as the edit looks - its look, its title - not the bare first picture.
                runCatching { api.projectCover(project, File(card.path, "poster.jpg").path, 540, 960) }
                made++
            } catch (error: Exception) {
                Log.w(TAG, "template $name was not made", error)
            } finally {
                project?.let { path ->
                    runCatching { api.close(path, save = false) }
                    withContext(Dispatchers.IO) { File(path).deleteRecursively() }
                }
            }
        }
        withContext(Dispatchers.IO) { scratch.deleteRecursively() }
        if (made > 0 || have.isNotEmpty()) prefs.edit().putInt("templatesSeeded", EDITION).apply()
        made > 0
    }

    private suspend fun build(context: Context, app: ConcatApplication, api: ConcatApi, path: String, spec: Spec, russian: Boolean) {
        suspend fun apply(command: JSONObject): ProjectView = api.apply(path, command)
        var view = api.open(path)

        // The slots: one placeholder file each, so each is a slot of its own.
        val folder = File(path).parentFile ?: File(path)
        val slotIds = spec.slots.indices.map { i ->
            val file = File(folder, (if (russian) "Клип" else "Clip") + " ${i + 1}.jpg")
            withContext(Dispatchers.IO) {
                context.assets.open(if (i % 2 == 0) "templates/slot-a.jpg" else "templates/slot-b.jpg").use { input ->
                    file.outputStream().use { input.copyTo(it) }
                }
            }
            val after = api.import(path, file.absolutePath)
            after.createdId ?: after.media.first { it.path == file.absolutePath }.id
        }
        view = apply(Commands.addClipsInSequence(slotIds, 0.0))
        // Each picture to its length, in order: a trim ripples the rest along.
        for ((index, mediaId) in slotIds.withIndex()) {
            val clip = view.clips.filter { it.mediaId == mediaId }.minByOrNull { it.start } ?: continue
            val delta = spec.slots[index] - clip.duration
            if (kotlin.math.abs(delta) > 0.01) view = apply(Commands.trimClip(clip.id, "end", delta, ripple = true))
        }
        val slotClips = slotIds.mapNotNull { id -> view.clips.filter { it.mediaId == id }.minByOrNull { it.start } }.sortedBy { it.start }
        val total = slotClips.maxOfOrNull { it.end } ?: 0.0

        // A square picture fills the tall frame over a blur of itself.
        view = apply(Commands.setTimelineBackground(view.timelineId, JSONObject().put("kind", "blur").put("amount", 0.6)))
        for (clip in slotClips) {
            view = apply(Commands.setChain(clip.id, "videoEffects", spec.looks.map(AppliedEffect::fresh)))
        }
        for (clip in slotClips.drop(1)) {
            view = apply(Commands.addTransitionClip(spec.transition, spec.transition.removePrefix("concat."), (clip.start - 0.35).coerceAtLeast(0.0), 0.7))
        }

        // The title, in its look, over the first seconds.
        val look = Library.textLooks(context).firstOrNull { it.id == spec.textLook }
        val words = if (russian) spec.titleRu else spec.titleEn
        val style = JSONObject(look?.style?.toString() ?: "{}").put("content", words)
        if (!style.has("fontSize")) style.put("fontSize", 0.08)
        view = apply(Commands.addTextClip(0.2, style, duration = (total - 0.4).coerceIn(1.0, 3.0)))
        val below = look?.offsetY ?: 0.0
        view.createdId?.let { id -> if (below != 0.0) view = apply(Commands.setClipTransform(id, 1.0, 0.0, below, 0.0)) }

        // The beat under it all, laid twice when it is shorter than the edit, and cut at its end.
        val music = Library.file(context, app.mediaDir, spec.music)
        val imported = api.import(path, music.absolutePath)
        val musicId = imported.createdId ?: imported.media.first { it.path == music.absolutePath }.id
        var at = 0.0
        while (at < total - 0.5) {
            view = apply(Commands.addClipsInSequence(listOf(musicId), at))
            val placed = view.clips.filter { it.mediaId == musicId }.maxByOrNull { it.start } ?: break
            at = placed.end
        }
        view.clips.filter { it.mediaId == musicId }.maxByOrNull { it.start }?.let { last ->
            if (last.end > total + 0.01) view = apply(Commands.trimClip(last.id, "end", total - last.end, ripple = false))
        }

        for (id in slotIds) view = apply(Commands.setMediaPlaceholder(id, true))
        apply(Commands.setCover(time = minOf(1.0, total / 2)))
    }
}
