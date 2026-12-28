package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import com.mostafayasser.alribat.R
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONArray

/**
 * Widget #7: Gentle 28-day Consistency Grid (anti-shame steady rhythm).
 */
class ConsistencyGridWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val accent = RibatWidgetArt.accentColor(context, widgetData)
        val fallbackTitle = context.getString(R.string.w_grid_title)
        val titleText = widgetData.getString("labelGridTitle", fallbackTitle) ?: fallbackTitle
        val subText = widgetData.getString("labelGridSubtitle", "") ?: ""
        val percent = widgetData.getInt("consistencyPercent", 0)
        val raw = widgetData.getString("gridLevelsJson", null)
        val levels = mutableListOf<Float>()
        if (!raw.isNullOrBlank()) {
            try {
                val arr = JSONArray(raw)
                for (i in 0 until arr.length()) {
                    levels.add(arr.optDouble(i, 0.0).toFloat())
                }
            } catch (_: Throwable) {
            }
        }

        val titleBmp = RibatWidgetArt.renderTextBitmap(
            context = context,
            prefs = widgetData,
            text = titleText,
            sizeSp = 14f,
            color = RibatWidgetArt.fgColor(context),
            bold = true,
            maxWidthDp = 150f
        )
        val gridBmp = RibatWidgetArt.renderConsistencyGrid(
            context = context,
            levels = levels,
            accent = accent,
            widthDp = 240f,
            heightDp = 82f
        )

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_consistency_grid).apply {
                setImageViewBitmap(R.id.iv_grid_title, titleBmp)
                setTextViewText(R.id.tv_grid_sub, subText)
                setTextViewText(R.id.tv_grid_percent, "$percent%")
                setTextColor(R.id.tv_grid_percent, accent)
                setImageViewBitmap(R.id.iv_grid_canvas, gridBmp)

                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(context, 900 + appWidgetId, "stats")
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
