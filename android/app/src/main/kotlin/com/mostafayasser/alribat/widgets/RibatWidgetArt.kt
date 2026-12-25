package com.mostafayasser.alribat.widgets

import android.content.Context
import android.content.SharedPreferences
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.graphics.Typeface
import android.util.TypedValue
import java.io.File
import java.util.concurrent.ConcurrentHashMap

/**
 * Shared rendering utility for all Al-Ribat home-screen widgets.
 *
 * - Dynamically resolves whatever font family the user picked inside the app
 *   (`thmanyah`, `custom`, or cached `google_fonts` files like `tajawal`,
 *   `cairo`, `ibmPlexSansArabic`, `rubik`), falling back gracefully to system sans.
 * - Renders crisp, tiny, density-aware vector-like bitmaps for headline text,
 *   progress tracks with glowing pulse heads, rounded badges, check circles,
 *   and Day Timeline rail nodes — keeping RemoteViews far under Android's 1 MB Binder cap.
 */
object RibatWidgetArt {

    private val typefaceCache = ConcurrentHashMap<String, Typeface>()

    fun isDarkMode(context: Context): Boolean {
        val uiMode = context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK
        return uiMode == Configuration.UI_MODE_NIGHT_YES
    }

    fun parseColorSafe(hex: String?, fallback: Int): Int {
        if (hex.isNullOrBlank()) return fallback
        return try {
            Color.parseColor(hex)
        } catch (_: IllegalArgumentException) {
            fallback
        }
    }

    fun withAlpha(color: Int, alphaFraction: Float): Int {
        val a = (alphaFraction.coerceIn(0f, 1f) * 255).toInt()
        return Color.argb(a, Color.red(color), Color.green(color), Color.blue(color))
    }

    fun accentColor(context: Context, prefs: SharedPreferences): Int {
        val key = if (isDarkMode(context)) "softHex" else "accentHex"
        val fallback = if (isDarkMode(context)) Color.parseColor("#34D399") else Color.parseColor("#0F9D76")
        return parseColorSafe(prefs.getString(key, null), fallback)
    }

    fun basePhaseColor(prefs: SharedPreferences): Int {
        return parseColorSafe(prefs.getString("accentHex", null), Color.parseColor("#0F9D76"))
    }

    fun deepPhaseColor(prefs: SharedPreferences): Int {
        return parseColorSafe(prefs.getString("deepHex", null), Color.parseColor("#0A4A3E"))
    }

    fun fgColor(context: Context): Int {
        return if (isDarkMode(context)) Color.parseColor("#F3F7F5") else Color.parseColor("#10201A")
    }

    fun mutedColor(context: Context): Int {
        return if (isDarkMode(context)) Color.parseColor("#99E8F3EE") else Color.parseColor("#8A10201A")
    }

    fun trackColor(context: Context): Int {
        return if (isDarkMode(context)) Color.parseColor("#20FFFFFF") else Color.parseColor("#160F3D2E")
    }

    fun resolveTypeface(
        context: Context,
        prefs: SharedPreferences,
        bold: Boolean
    ): Typeface {
        val family = prefs.getString("fontFamily", "thmanyah") ?: "thmanyah"
        val customPath = prefs.getString("customFontPath", "") ?: ""
        val cacheKey = "$family|$customPath|${if (bold) "B" else "R"}"
        typefaceCache[cacheKey]?.let { return it }

        val loaded: Typeface? = when (family) {
            "thmanyah" -> loadAssetFont(
                context,
                if (bold) "flutter_assets/assets/fonts/thmanyahsans-Bold.otf"
                else "flutter_assets/assets/fonts/thmanyahsans-Regular.otf"
            )
            "custom" -> loadFileFont(customPath)
            "tajawal", "cairo", "ibmPlexSansArabic", "rubik" -> {
                findCachedGoogleFont(context, family, bold)
                    ?: loadAssetFont(
                        context,
                        if (bold) "flutter_assets/assets/fonts/thmanyahsans-Bold.otf"
                        else "flutter_assets/assets/fonts/thmanyahsans-Regular.otf"
                    )
            }
            else -> null
        }

        val resolved = loaded ?: if (bold) {
            Typeface.create("sans-serif-medium", Typeface.BOLD)
        } else {
            Typeface.create("sans-serif", Typeface.NORMAL)
        }
        typefaceCache[cacheKey] = resolved
        return resolved
    }

    private fun loadAssetFont(context: Context, assetPath: String): Typeface? {
        return try {
            Typeface.createFromAsset(context.assets, assetPath)
        } catch (_: Throwable) {
            null
        }
    }

    private fun loadFileFont(path: String): Typeface? {
        if (path.isBlank()) return null
        return try {
            val file = File(path)
            if (file.exists() && file.canRead()) Typeface.createFromFile(file) else null
        } catch (_: Throwable) {
            null
        }
    }

    /**
     * Searches Flutter `google_fonts` cache folders (`app_flutter` / `filesDir` / `cacheDir`)
     * for a downloaded TTF matching the selected family so widgets mirror the app font
     * without bundling duplicate font files in the APK.
     */
    private fun findCachedGoogleFont(
        context: Context,
        familyKey: String,
        bold: Boolean
    ): Typeface? {
        val needle = when (familyKey) {
            "ibmPlexSansArabic" -> "ibmplexsansarabic"
            else -> familyKey.lowercase()
        }
        val weightHint = if (bold) "bold" else "regular"
        val roots = listOfNotNull(
            context.filesDir?.parentFile?.let { File(it, "app_flutter") },
            context.filesDir,
            context.cacheDir
        )
        var fallbackCandidate: File? = null
        for (root in roots) {
            if (!root.exists()) continue
            val matches = root.listFiles()?.filter { f ->
                f.isFile && (f.name.endsWith(".ttf", true) || f.name.endsWith(".otf", true)) &&
                    f.name.lowercase().replace("_", "").replace("-", "").contains(needle)
            }.orEmpty()
            val exact = matches.firstOrNull { it.name.lowercase().contains(weightHint) }
            if (exact != null) return loadFileFont(exact.absolutePath)
            if (fallbackCandidate == null && matches.isNotEmpty()) {
                fallbackCandidate = matches.first()
            }
        }
        return fallbackCandidate?.let { loadFileFont(it.absolutePath) }
    }

    private fun dp(context: Context, value: Float): Float =
        TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value, context.resources.displayMetrics)

    private fun sp(context: Context, value: Float): Float =
        TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, value, context.resources.displayMetrics)

    /**
     * Renders a crisp headline text bitmap using the user's selected app font.
     */
    fun renderTextBitmap(
        context: Context,
        prefs: SharedPreferences,
        text: String,
        sizeSp: Float,
        color: Int,
        bold: Boolean = true,
        maxWidthDp: Float = 260f
    ): Bitmap {
        val safeText = text.ifBlank { " " }
        val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.SUBPIXEL_TEXT_FLAG).apply {
            this.color = color
            this.textSize = sp(context, sizeSp)
            this.typeface = resolveTypeface(context, prefs, bold)
        }
        val maxW = dp(context, maxWidthDp).toInt().coerceAtLeast(16)
        var measured = paint.measureText(safeText)
        if (measured > maxW) {
            val scale = maxW / measured
            paint.textSize = (paint.textSize * scale).coerceAtLeast(sp(context, 10f))
            measured = paint.measureText(safeText)
        }
        val fm = paint.fontMetrics
        val pad = dp(context, 2f)
        val w = (measured + pad * 2).toInt().coerceIn(8, maxW + 12)
        val h = ((fm.descent - fm.ascent) + pad * 2).toInt().coerceAtLeast(12)

        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bmp)
        canvas.drawText(safeText, pad, pad - fm.ascent, paint)
        return bmp
    }

    /**
     * Renders a smooth rounded progress bar with an optional luminous tip dot
     * representing living time passing toward the next prayer.
     */
    fun renderProgressBar(
        context: Context,
        progressFraction: Float,
        fillColor: Int,
        trackColor: Int,
        widthDp: Float = 240f,
        heightDp: Float = 8f,
        isRtl: Boolean = true
    ): Bitmap {
        val w = dp(context, widthDp).toInt().coerceAtLeast(40)
        val h = dp(context, heightDp).toInt().coerceAtLeast(8)
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bmp)
        val barH = h * 0.56f
        val top = (h - barH) / 2f
        val radius = barH / 2f

        val trackPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = trackColor }
        canvas.drawRoundRect(RectF(0f, top, w.toFloat(), top + barH), radius, radius, trackPaint)

        val p = progressFraction.coerceIn(0.03f, 1f)
        val fillW = w * p
        val fillPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = fillColor }
        val rect = if (isRtl) {
            RectF(w - fillW, top, w.toFloat(), top + barH)
        } else {
            RectF(0f, top, fillW, top + barH)
        }
        canvas.drawRoundRect(rect, radius, radius, fillPaint)

        // Luminous living head halo
        val cx = if (isRtl) (w - fillW).coerceIn(radius, w - radius) else fillW.coerceIn(radius, w - radius)
        val cy = h / 2f
        val haloPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = withAlpha(fillColor, 0.28f) }
        canvas.drawCircle(cx, cy, h * 0.48f, haloPaint)
        val dotPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = fillColor }
        canvas.drawCircle(cx, cy, barH * 0.62f, dotPaint)

        return bmp
    }

    /**
     * Renders a crisp rounded check circle (filled with checkmark when [checked],
     * outlined ring when unchecked, or subtle halo when [active]).
     */
    fun renderCheckCircle(
        context: Context,
        checked: Boolean,
        active: Boolean,
        accent: Int,
        borderColor: Int,
        sizeDp: Float = 24f
    ): Bitmap {
        val s = dp(context, sizeDp).toInt().coerceAtLeast(18)
        val bmp = Bitmap.createBitmap(s, s, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bmp)
        val cx = s / 2f
        val cy = s / 2f
        val r = s * 0.40f

        when {
            checked -> {
                val bg = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = accent }
                canvas.drawCircle(cx, cy, r, bg)
                drawCheckmark(canvas, cx, cy, r * 0.56f, Color.WHITE, dp(context, 1.9f))
            }
            active -> {
                val halo = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = withAlpha(accent, 0.22f) }
                canvas.drawCircle(cx, cy, s * 0.48f, halo)
                val ring = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                    color = accent
                    style = Paint.Style.STROKE
                    strokeWidth = dp(context, 2f)
                }
                canvas.drawCircle(cx, cy, r, ring)
                val dot = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = accent }
                canvas.drawCircle(cx, cy, r * 0.34f, dot)
            }
            else -> {
                val ring = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                    color = borderColor
                    style = Paint.Style.STROKE
                    strokeWidth = dp(context, 1.6f)
                }
                canvas.drawCircle(cx, cy, r, ring)
            }
        }
        return bmp
    }

    /**
     * Renders a continuous vertical timeline node + connecting rail for the Day Map widget (#10).
     */
    fun renderTimelineNode(
        context: Context,
        isDone: Boolean,
        isActive: Boolean,
        showTopLine: Boolean,
        showBottomLine: Boolean,
        topLineDone: Boolean,
        bottomLineDone: Boolean,
        accent: Int,
        lineColor: Int
    ): Bitmap {
        val w = dp(context, 22f).toInt()
        val h = dp(context, 48f).toInt()
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bmp)
        val cx = w / 2f
        val cy = h / 2f
        val lineW = dp(context, 2.2f)

        val linePaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            strokeWidth = lineW
            strokeCap = Paint.Cap.ROUND
        }
        if (showTopLine) {
            linePaint.color = if (topLineDone) accent else lineColor
            canvas.drawLine(cx, 0f, cx, cy - dp(context, 8f), linePaint)
        }
        if (showBottomLine) {
            linePaint.color = if (bottomLineDone) accent else lineColor
            canvas.drawLine(cx, cy + dp(context, 8f), cx, h.toFloat(), linePaint)
        }

        val r = dp(context, 7f)
        when {
            isDone -> {
                val p = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = accent }
                canvas.drawCircle(cx, cy, r, p)
                drawCheckmark(canvas, cx, cy, r * 0.56f, Color.WHITE, dp(context, 1.7f))
            }
            isActive -> {
                val halo = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = withAlpha(accent, 0.28f) }
                canvas.drawCircle(cx, cy, dp(context, 10.5f), halo)
                val p = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = accent }
                canvas.drawCircle(cx, cy, dp(context, 6.5f), p)
                val inner = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = Color.WHITE }
                canvas.drawCircle(cx, cy, dp(context, 2.4f), inner)
            }
            else -> {
                val ring = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                    color = lineColor
                    style = Paint.Style.STROKE
                    strokeWidth = dp(context, 1.9f)
                }
                canvas.drawCircle(cx, cy, r * 0.85f, ring)
            }
        }
        return bmp
    }

    /**
     * Renders a softly tinted rounded rectangle background for active pills/rows.
     */
    fun renderTintedCard(
        context: Context,
        fillColor: Int,
        strokeColor: Int? = null,
        widthDp: Float = 200f,
        heightDp: Float = 56f,
        radiusDp: Float = 16f
    ): Bitmap {
        val w = dp(context, widthDp).toInt().coerceAtLeast(16)
        val h = dp(context, heightDp).toInt().coerceAtLeast(16)
        val r = dp(context, radiusDp)
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bmp)
        val rect = RectF(1f, 1f, w - 1f, h - 1f)
        val fill = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = fillColor }
        canvas.drawRoundRect(rect, r, r, fill)
        if (strokeColor != null) {
            val stroke = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                color = strokeColor
                style = Paint.Style.STROKE
                strokeWidth = dp(context, 1.1f)
            }
            canvas.drawRoundRect(rect, r, r, stroke)
        }
        return bmp
    }

    private fun drawCheckmark(
        canvas: Canvas,
        cx: Float,
        cy: Float,
        size: Float,
        color: Int,
        strokeWidth: Float
    ) {
        val path = Path().apply {
            moveTo(cx - size * 0.9f, cy + size * 0.05f)
            lineTo(cx - size * 0.2f, cy + size * 0.72f)
            lineTo(cx + size * 0.95f, cy - size * 0.65f)
        }
        val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            this.color = color
            this.style = Paint.Style.STROKE
            this.strokeWidth = strokeWidth
            this.strokeCap = Paint.Cap.ROUND
            this.strokeJoin = Paint.Join.ROUND
        }
        canvas.drawPath(path, paint)
    }
}
