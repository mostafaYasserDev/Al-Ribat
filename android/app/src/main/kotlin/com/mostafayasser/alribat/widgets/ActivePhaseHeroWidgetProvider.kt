package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Color
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import com.mostafayasser.alribat.R
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Widget #6: Active Phase Hero card — dynamic prayer-phase gradient,
 * live countdown pill, top priority task (in user's selected font),
 * and quick Start Focus / Mark Done buttons.
 */
class ActivePhaseHeroWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val baseColor = RibatWidgetArt.basePhaseColor(widgetData)
        val deepColor = RibatWidgetArt.deepPhaseColor(widgetData)
        val phaseTitle = widgetData.getString("activePhaseTitle", "") ?: ""
        val fallbackKicker = context.getString(R.string.w_hero_priority)
        val kicker = widgetData.getString("labelHeroPriority", fallbackKicker) ?: fallbackKicker
        val taskId = widgetData.getString("heroTaskId", "") ?: ""
        val taskTitle = widgetData.getString("heroTaskTitle", "") ?: ""
        val dayKey = widgetData.getString("dayKey", "") ?: ""
        val fallbackBtnFocus = context.getString(R.string.w_hero_start_focus)
        val fallbackBtnDone = context.getString(R.string.w_hero_done)
        val btnFocus = widgetData.getString("labelHeroStartFocus", fallbackBtnFocus) ?: fallbackBtnFocus
        val btnDone = widgetData.getString("labelHeroDone", fallbackBtnDone) ?: fallbackBtnDone
        val nextEpochMs = widgetData.getLong("nextPrayerEpochMs", 0L)
        val remainingMs = (nextEpochMs - System.currentTimeMillis()).coerceAtLeast(0L)

        val bgBmp = RibatWidgetArt.renderGradientHero(
            context = context,
            startColor = deepColor,
            endColor = baseColor,
            widthDp = 300f,
            heightDp = 150f,
            radiusDp = 28f
        )
        val taskBmp = RibatWidgetArt.renderTextBitmap(
            context = context,
            prefs = widgetData,
            text = taskTitle,
            sizeSp = 17f,
            color = Color.WHITE,
            bold = true,
            maxWidthDp = 260f
        )

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_active_phase_hero).apply {
                setImageViewBitmap(R.id.iv_hero_bg, bgBmp)
                setTextViewText(R.id.tv_hero_phase, phaseTitle)
                setTextViewText(R.id.tv_hero_kicker, kicker)
                setImageViewBitmap(R.id.iv_hero_task, taskBmp)
                setTextViewText(R.id.btn_hero_focus, btnFocus)
                setTextViewText(R.id.btn_hero_done, btnDone)

                val base = SystemClock.elapsedRealtime() + remainingMs
                setChronometer(R.id.chrono_hero, base, if (remainingMs > 0L) null else "00:00", remainingMs > 0L)
                setChronometerCountDown(R.id.chrono_hero, true)

                setOnClickPendingIntent(
                    R.id.btn_hero_focus,
                    RibatWidgetIntents.openApp(context, 8000 + appWidgetId, "focus")
                )

                if (taskId.isNotBlank() && dayKey.isNotBlank()) {
                    setViewVisibility(R.id.btn_hero_done, View.VISIBLE)
                    setOnClickPendingIntent(
                        R.id.btn_hero_done,
                        RibatWidgetIntents.toggleTask(context, 8100 + appWidgetId, taskId, dayKey)
                    )
                } else {
                    setViewVisibility(R.id.btn_hero_done, View.GONE)
                }

                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(context, 800 + appWidgetId, "home")
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
