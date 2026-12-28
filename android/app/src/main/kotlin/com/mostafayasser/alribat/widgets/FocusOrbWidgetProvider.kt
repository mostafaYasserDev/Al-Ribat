package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import com.mostafayasser.alribat.R
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Widget #4: Quick Focus Orb.
 * Shows a luminous play orb when idle, and morphs into a live ticking
 * countdown ring (`Chronometer`) while a focus session is active.
 */
class FocusOrbWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val accent = RibatWidgetArt.accentColor(context, widgetData)
        val deep = RibatWidgetArt.deepPhaseColor(widgetData)
        val isActive = widgetData.getBoolean("focusActive", false)
        val isPaused = widgetData.getBoolean("focusPaused", false)
        val title = widgetData.getString("focusTitle", "") ?: ""
        val endEpochMs = readLongSafe(widgetData, "focusEndEpochMs", 0L)
        val remainingSec = readIntSafe(widgetData, "focusRemainingSec", 0)
        val progress = readFloatSafe(widgetData, "focusProgress", 0f)

        val fallbackFocus = context.getString(R.string.w_focus_title)
        val fallbackStart25 = context.getString(R.string.w_focus_start_25)
        val fallbackRunning = context.getString(R.string.w_focus_running)
        val fallbackPaused = context.getString(R.string.w_focus_paused)
        val focusLabel = widgetData.getString("labelFocusTitle", fallbackFocus) ?: fallbackFocus
        val start25 = widgetData.getString("labelFocusStart25", fallbackStart25) ?: fallbackStart25
        val runningLabel = widgetData.getString("labelFocusRunning", fallbackRunning) ?: fallbackRunning
        val pausedLabel = widgetData.getString("labelFocusPaused", fallbackPaused) ?: fallbackPaused

        val nowMs = System.currentTimeMillis()
        val remainingMs = if (isPaused) (remainingSec * 1000L) else (endEpochMs - nowMs).coerceAtLeast(0L)
        val orbBmp = RibatWidgetArt.renderFocusOrb(
            context = context,
            accent = accent,
            deep = deep,
            progress = progress,
            isRunning = isActive,
            sizeDp = 68f
        )
        val dotBmp = RibatWidgetArt.renderCheckCircle(
            context = context,
            checked = false,
            active = true,
            accent = accent,
            borderColor = accent,
            sizeDp = 10f
        )

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_focus_orb).apply {
                setImageViewBitmap(R.id.iv_focus_orb, orbBmp)
                setImageViewBitmap(R.id.iv_focus_dot, dotBmp)

                if (isActive) {
                    setTextViewText(R.id.tv_focus_label, if (isPaused) pausedLabel else runningLabel)
                    setTextColor(R.id.tv_focus_label, accent)
                    setViewVisibility(R.id.chrono_focus_orb, View.VISIBLE)
                    val base = SystemClock.elapsedRealtime() + remainingMs
                    val running = !isPaused && remainingMs > 0L
                    setChronometer(R.id.chrono_focus_orb, base, if (remainingMs > 0L) null else "00:00", running)
                    setChronometerCountDown(R.id.chrono_focus_orb, true)
                    setTextViewText(R.id.tv_focus_bottom, title.ifBlank { focusLabel })
                } else {
                    setTextViewText(R.id.tv_focus_label, focusLabel)
                    setTextColor(R.id.tv_focus_label, RibatWidgetArt.mutedColor(context))
                    setViewVisibility(R.id.chrono_focus_orb, View.GONE)
                    setTextViewText(R.id.tv_focus_bottom, start25)
                }

                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(
                        context,
                        600 + appWidgetId,
                        if (isActive) "focus" else "focus_quick_25"
                    )
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }

    private fun readLongSafe(prefs: SharedPreferences, key: String, default: Long): Long {
        val raw = prefs.all[key] ?: return default
        return when (raw) {
            is Long -> raw
            is Int -> raw.toLong()
            is Double -> raw.toLong()
            is Float -> raw.toLong()
            is String -> raw.toLongOrNull() ?: default
            else -> default
        }
    }

    private fun readIntSafe(prefs: SharedPreferences, key: String, default: Int): Int {
        val raw = prefs.all[key] ?: return default
        return when (raw) {
            is Int -> raw
            is Long -> raw.toInt()
            is Double -> raw.toInt()
            is Float -> raw.toInt()
            is String -> raw.toIntOrNull() ?: default
            else -> default
        }
    }

    private fun readFloatSafe(prefs: SharedPreferences, key: String, default: Float): Float {
        val raw = prefs.all[key] ?: return default
        return when (raw) {
            is Float -> raw
            is Double -> raw.toFloat()
            // `home_widget` stores Dart `double` values as raw IEEE-754 Long bits in SharedPreferences.
            is Long -> java.lang.Double.longBitsToDouble(raw).toFloat().let {
                if (it.isFinite()) it else default
            }
            is Int -> raw.toFloat()
            is String -> raw.toFloatOrNull() ?: default
            else -> default
        }
    }
}
