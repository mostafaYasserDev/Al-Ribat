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
        val endEpochMs = widgetData.getLong("focusEndEpochMs", 0L)
        val remainingSec = widgetData.getInt("focusRemainingSec", 0)
        val progress = widgetData.getFloat("focusProgress", 0f)

        val focusLabel = widgetData.getString("labelFocusTitle", "تركيز") ?: "تركيز"
        val start25 = widgetData.getString("labelFocusStart25", "ابدأ 25 د") ?: "ابدأ 25 د"
        val runningLabel = widgetData.getString("labelFocusRunning", "جلسة جارية") ?: "جلسة جارية"
        val pausedLabel = widgetData.getString("labelFocusPaused", "متوقفة مؤقتاً") ?: "متوقفة مؤقتاً"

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
                    setChronometer(R.id.chrono_focus_orb, base, null, !isPaused && remainingMs > 0L)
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
}
