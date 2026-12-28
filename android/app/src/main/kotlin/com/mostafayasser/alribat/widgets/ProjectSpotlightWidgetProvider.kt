package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import com.mostafayasser.alribat.R
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Widget #9: Project Spotlight — featured project progress, percentage, and next task.
 */
class ProjectSpotlightWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val accent = RibatWidgetArt.accentColor(context, widgetData)
        val isRtl = widgetData.getBoolean("isRtl", true)
        val hasProject = widgetData.getBoolean("hasProject", false)

        val projName = if (hasProject) {
            widgetData.getString("projectName", "") ?: ""
        } else {
            val fallbackEmpty = context.getString(R.string.w_project_empty_title)
            widgetData.getString("labelProjectEmptyTitle", fallbackEmpty) ?: fallbackEmpty
        }
        val nextTask = if (hasProject) {
            widgetData.getString("projectNextTask", "") ?: ""
        } else {
            widgetData.getString("labelProjectEmptySub", "") ?: ""
        }
        val done = widgetData.getInt("projectDone", 0)
        val total = widgetData.getInt("projectTotal", 0)
        val percent = if (hasProject) widgetData.getInt("projectPercent", 0) else 0
        val fallbackCont = context.getString(R.string.w_project_continue)
        val contLabel = widgetData.getString("labelProjectContinue", fallbackCont) ?: fallbackCont

        val nameBmp = RibatWidgetArt.renderTextBitmap(
            context = context,
            prefs = widgetData,
            text = projName,
            sizeSp = 15f,
            color = RibatWidgetArt.fgColor(context),
            bold = true,
            maxWidthDp = 185f
        )
        val barBmp = RibatWidgetArt.renderProgressBar(
            context = context,
            progressFraction = if (hasProject) (percent / 100f) else 0.04f,
            fillColor = accent,
            trackColor = RibatWidgetArt.trackColor(context),
            widthDp = 240f,
            heightDp = 10f,
            isRtl = isRtl
        )

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_project_spotlight).apply {
                setImageViewBitmap(R.id.iv_proj_name, nameBmp)
                setTextViewText(R.id.tv_proj_next, nextTask)
                setTextViewText(R.id.tv_proj_percent, "$percent%")
                setTextColor(R.id.tv_proj_percent, accent)
                setImageViewBitmap(R.id.iv_proj_bar, barBmp)
                setTextViewText(R.id.tv_proj_count, if (hasProject) "$done / $total" else "")
                setTextViewText(R.id.tv_proj_continue, "$contLabel ›")

                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(context, 950 + appWidgetId, "projects")
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
