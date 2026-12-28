package com.mostafayasser.alribat

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Paint
import android.view.View
import android.widget.RemoteViews
import com.mostafayasser.alribat.widgets.RibatWidgetArt
import com.mostafayasser.alribat.widgets.RibatWidgetIntents
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONArray

/**
 * Widget #3 (Modern Upgrade of legacy HabitsWidgetProvider):
 * Interactive Today's Tasks with crisp check circles, prayer phase labels,
 * tactile Material ripple cards, and quick "+" button.
 */
class HabitsWidgetProvider : HomeWidgetProvider() {

    private val rowIds = intArrayOf(R.id.task_row_0, R.id.task_row_1, R.id.task_row_2)
    private val checkIds = intArrayOf(R.id.task_check_0, R.id.task_check_1, R.id.task_check_2)
    private val titleIds = intArrayOf(R.id.task_title_0, R.id.task_title_1, R.id.task_title_2)
    private val phaseIds = intArrayOf(R.id.task_phase_0, R.id.task_phase_1, R.id.task_phase_2)

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val accent = RibatWidgetArt.accentColor(context, widgetData)
        val fg = RibatWidgetArt.fgColor(context)
        val muted = RibatWidgetArt.mutedColor(context)

        val totalHabits = widgetData.getInt("totalHabits", 0)
        val completedHabits = widgetData.getInt("completedHabits", 0)
        val dayKey = widgetData.getString("dayKey", "") ?: ""
        val fallbackTitle = context.getString(R.string.w_tasks_title)
        val fallbackEmpty = context.getString(R.string.w_tasks_empty)
        val titleText = widgetData.getString("labelTasksTitle", fallbackTitle) ?: fallbackTitle
        val emptyText = widgetData.getString("labelTasksEmpty", fallbackEmpty) ?: fallbackEmpty

        val raw = widgetData.getString("tasksJson", null)
        val arr = try {
            if (raw.isNullOrBlank()) JSONArray() else JSONArray(raw)
        } catch (_: Throwable) {
            JSONArray()
        }

        val titleBmp = RibatWidgetArt.renderTextBitmap(
            context = context,
            prefs = widgetData,
            text = titleText,
            sizeSp = 15f,
            color = fg,
            bold = true,
            maxWidthDp = 160f
        )

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.habits_widget).apply {
                setImageViewBitmap(R.id.iv_tasks_title, titleBmp)
                setTextViewText(R.id.tv_tasks_counter, "$completedHabits / $totalHabits")
                setTextColor(R.id.tv_tasks_counter, accent)

                setOnClickPendingIntent(
                    R.id.btn_tasks_add,
                    RibatWidgetIntents.openApp(context, 4000 + appWidgetId, "add_task")
                )

                if (arr.length() == 0) {
                    for (i in 0 until 3) setViewVisibility(rowIds[i], View.GONE)
                    setViewVisibility(R.id.tv_tasks_empty, View.VISIBLE)
                    setTextViewText(R.id.tv_tasks_empty, emptyText)
                } else {
                    setViewVisibility(R.id.tv_tasks_empty, View.GONE)
                    for (i in 0 until 3) {
                        val obj = arr.optJSONObject(i)
                        if (obj == null) {
                            setViewVisibility(rowIds[i], View.GONE)
                            continue
                        }
                        setViewVisibility(rowIds[i], View.VISIBLE)
                        val taskId = obj.optString("id")
                        val taskTitle = obj.optString("title")
                        val phaseLabel = obj.optString("phaseLabel")
                        val isDone = obj.optBoolean("isDone", false)

                        setImageViewBitmap(
                            checkIds[i],
                            RibatWidgetArt.renderCheckCircle(
                                context = context,
                                checked = isDone,
                                active = false,
                                accent = accent,
                                borderColor = RibatWidgetArt.withAlpha(accent, 0.72f),
                                sizeDp = 22f
                            )
                        )
                        setTextViewText(titleIds[i], taskTitle)
                        setTextColor(titleIds[i], if (isDone) muted else fg)
                        setInt(
                            titleIds[i],
                            "setPaintFlags",
                            if (isDone) Paint.ANTI_ALIAS_FLAG or Paint.STRIKE_THRU_TEXT_FLAG
                            else Paint.ANTI_ALIAS_FLAG
                        )
                        setTextViewText(phaseIds[i], phaseLabel)
                        setViewVisibility(
                            phaseIds[i],
                            if (phaseLabel.isBlank()) View.GONE else View.VISIBLE
                        )

                        setOnClickPendingIntent(
                            rowIds[i],
                            RibatWidgetIntents.toggleTask(
                                context = context,
                                requestCode = 5000 + appWidgetId * 10 + i,
                                taskId = taskId,
                                dayKey = dayKey
                            )
                        )
                    }
                }

                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(context, 400 + appWidgetId, "home")
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
