package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Color
import android.widget.RemoteViews
import com.mostafayasser.alribat.R
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Widget #5: Daily Rings (Apple Watch-inspired balance of Prayers, Tasks, Focus).
 */
class DailyRingsWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val accent = RibatWidgetArt.accentColor(context, widgetData)
        val prayed = widgetData.getInt("prayedCount", 0)
        val totalPrayers = widgetData.getInt("totalPrayers", 5).coerceAtLeast(1)
        val doneTasks = widgetData.getInt("completedHabits", 0)
        val totalTasks = widgetData.getInt("totalHabits", 0)
        val focusMin = widgetData.getInt("focusMinutesToday", 0)
        val fallbackMinShort = context.getString(R.string.w_rings_min_short)
        val minShort = widgetData.getString("labelRingsMinShort", fallbackMinShort) ?: fallbackMinShort

        val pProg = prayed.toFloat() / totalPrayers.toFloat()
        val tProg = if (totalTasks > 0) doneTasks.toFloat() / totalTasks.toFloat() else 0f
        val fProg = (focusMin.toFloat() / 60f).coerceIn(0f, 1f)

        val ringsBmp = RibatWidgetArt.renderDailyRings(
            context = context,
            prayersProgress = pProg,
            tasksProgress = tProg,
            focusProgress = fProg,
            prayerColor = accent,
            taskColor = Color.parseColor("#3B82F6"),
            focusColor = Color.parseColor("#F59E0B"),
            trackColor = RibatWidgetArt.trackColor(context),
            sizeDp = 88f
        )

        val fallbackPrayers = context.getString(R.string.w_rings_prayers)
        val fallbackTasks = context.getString(R.string.w_rings_tasks)
        val fallbackFocus = context.getString(R.string.w_rings_focus)
        val lblPrayers = widgetData.getString("labelRingsPrayers", fallbackPrayers) ?: fallbackPrayers
        val lblTasks = widgetData.getString("labelRingsTasks", fallbackTasks) ?: fallbackTasks
        val lblFocus = widgetData.getString("labelRingsFocus", fallbackFocus) ?: fallbackFocus

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_daily_rings).apply {
                setImageViewBitmap(R.id.iv_rings_chart, ringsBmp)
                setTextViewText(R.id.tv_ring_prayers_lbl, lblPrayers)
                setTextViewText(R.id.tv_ring_prayers_val, "$prayed/$totalPrayers")
                setTextColor(R.id.tv_ring_prayers_val, accent)

                setTextViewText(R.id.tv_ring_tasks_lbl, lblTasks)
                setTextViewText(R.id.tv_ring_tasks_val, "$doneTasks/$totalTasks")

                setTextViewText(R.id.tv_ring_focus_lbl, lblFocus)
                setTextViewText(R.id.tv_ring_focus_val, "$focusMin $minShort")

                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(context, 700 + appWidgetId, "stats")
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
