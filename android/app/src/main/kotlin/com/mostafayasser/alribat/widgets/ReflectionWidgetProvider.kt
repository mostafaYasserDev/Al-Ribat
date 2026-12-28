package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import com.mostafayasser.alribat.R
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Widget #8: Daily Reflection / Pinned Quote with quick write button.
 */
class ReflectionWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val accent = RibatWidgetArt.accentColor(context, widgetData)
        val fallbackMotto = context.getString(R.string.w_reflection_motto)
        val fallbackTitle = context.getString(R.string.w_reflection_title)
        val motto = widgetData.getString("labelReflectionMotto", fallbackMotto) ?: fallbackMotto
        val title = widgetData.getString("labelReflectionTitle", fallbackTitle) ?: fallbackTitle
        val body = widgetData.getString("reflectionText", "") ?: ""
        val date = widgetData.getString("reflectionDate", "") ?: ""
        val fallbackWrite = context.getString(R.string.w_reflection_write)
        val writeLbl = widgetData.getString("labelReflectionWrite", fallbackWrite) ?: fallbackWrite

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_reflection).apply {
                setTextViewText(R.id.tv_refl_motto, motto)
                setTextColor(R.id.tv_refl_motto, accent)
                setTextViewText(R.id.tv_refl_title, title)
                setTextViewText(R.id.tv_refl_body, body)
                setTextViewText(R.id.tv_refl_date, date)
                setTextViewText(R.id.btn_refl_write, "$writeLbl ✎")

                setOnClickPendingIntent(
                    R.id.btn_refl_write,
                    RibatWidgetIntents.openApp(context, 9200 + appWidgetId, "reflection_new")
                )
                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(context, 920 + appWidgetId, "reflections")
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
