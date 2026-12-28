package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Color
import android.os.SystemClock
import android.widget.RemoteViews
import com.mostafayasser.alribat.R
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Widget #1: Next Prayer & Live Countdown.
 * Uses Android's native `Chronometer` (countdown mode) so the clock ticks live
 * every second with zero background CPU or battery drain.
 */
class NextPrayerWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val accent = RibatWidgetArt.accentColor(context, widgetData)
        val isRtl = widgetData.getBoolean("isRtl", true)
        val phaseLabel = widgetData.getString("activePhaseTitle", null)
            ?: widgetData.getString("labelNextPrayer", "") ?: ""
        val nextName = widgetData.getString("nextPrayerName", "—") ?: "—"
        val nextTime = widgetData.getString("nextPrayerTimeLabel", "") ?: ""
        val nextEpochMs = widgetData.getLong("nextPrayerEpochMs", 0L)
        val phaseStartMs = widgetData.getLong("phaseStartMs", 0L)
        val phaseEndMs = widgetData.getLong("phaseEndMs", nextEpochMs)

        val nowMs = System.currentTimeMillis()
        val remainingMs = (nextEpochMs - nowMs).coerceAtLeast(0L)
        val progress = if (phaseEndMs > phaseStartMs) {
            ((nowMs - phaseStartMs).toFloat() / (phaseEndMs - phaseStartMs).toFloat())
                .coerceIn(0.03f, 1f)
        } else 0.5f

        val dotBmp = RibatWidgetArt.renderCheckCircle(
            context = context,
            checked = false,
            active = true,
            accent = accent,
            borderColor = accent,
            sizeDp = 12f
        )
        val nameBmp = RibatWidgetArt.renderTextBitmap(
            context = context,
            prefs = widgetData,
            text = nextName,
            sizeSp = 22f,
            color = accent,
            bold = true,
            maxWidthDp = 140f
        )
        val barBmp = RibatWidgetArt.renderProgressBar(
            context = context,
            progressFraction = progress,
            fillColor = accent,
            trackColor = RibatWidgetArt.trackColor(context),
            widthDp = 240f,
            heightDp = 10f,
            isRtl = isRtl
        )

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_next_prayer).apply {
                setImageViewBitmap(R.id.iv_phase_dot, dotBmp)
                setTextViewText(R.id.tv_phase_label, phaseLabel)
                setTextViewText(R.id.tv_next_time, nextTime)
                setImageViewBitmap(R.id.iv_prayer_name, nameBmp)
                setImageViewBitmap(R.id.iv_progress_bar, barBmp)

                // Live native countdown Chronometer (zero battery overhead!)
                val base = SystemClock.elapsedRealtime() + remainingMs
                setChronometer(R.id.chrono_countdown, base, if (remainingMs > 0L) null else "00:00", remainingMs > 0L)
                setChronometerCountDown(R.id.chrono_countdown, true)
                setTextColor(
                    R.id.chrono_countdown,
                    if (remainingMs > 0L) RibatWidgetArt.fgColor(context) else Color.parseColor("#34D399")
                )

                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(context, 100 + appWidgetId, "home")
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
