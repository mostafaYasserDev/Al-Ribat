package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.os.Bundle
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import com.mostafayasser.alribat.R
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONArray

/**
 * Widget #10 (Flagship): Day Map — Prayer-to-Prayer vertical timeline.
 *
 * Features:
 * - Continuous glowing vertical rail rendered via Canvas (`RibatWidgetArt.renderTimelineNode`).
 * - Live ticking `Chronometer` pill for the next prayer countdown.
 * - Direct tap on any prayer row to confirm "صليت ✓" optimistically.
 * - Responsive resizing (`onAppWidgetOptionsChanged`): hides outer rows when shrunk compact.
 */
class DayTimelineWidgetProvider : HomeWidgetProvider() {

    private val rowIds = intArrayOf(
        R.id.dm_row_0, R.id.dm_row_1, R.id.dm_row_2, R.id.dm_row_3, R.id.dm_row_4
    )
    private val nodeIds = intArrayOf(
        R.id.dm_node_0, R.id.dm_node_1, R.id.dm_node_2, R.id.dm_node_3, R.id.dm_node_4
    )
    private val bgIds = intArrayOf(
        R.id.dm_bg_0, R.id.dm_bg_1, R.id.dm_bg_2, R.id.dm_bg_3, R.id.dm_bg_4
    )
    private val nameIds = intArrayOf(
        R.id.dm_name_0, R.id.dm_name_1, R.id.dm_name_2, R.id.dm_name_3, R.id.dm_name_4
    )
    private val timeIds = intArrayOf(
        R.id.dm_time_0, R.id.dm_time_1, R.id.dm_time_2, R.id.dm_time_3, R.id.dm_time_4
    )
    private val tasksIds = intArrayOf(
        R.id.dm_tasks_0, R.id.dm_tasks_1, R.id.dm_tasks_2, R.id.dm_tasks_3, R.id.dm_tasks_4
    )
    private val checkIds = intArrayOf(
        R.id.dm_check_0, R.id.dm_check_1, R.id.dm_check_2, R.id.dm_check_3, R.id.dm_check_4
    )

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle
    ) {
        super.onAppWidgetOptionsChanged(context, appWidgetManager, appWidgetId, newOptions)
        val prefs = es.antonborri.home_widget.HomeWidgetPlugin.getData(context)
        onUpdate(context, appWidgetManager, intArrayOf(appWidgetId), prefs)
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val accent = RibatWidgetArt.accentColor(context, widgetData)
        val muted = RibatWidgetArt.mutedColor(context)
        val lineColor = RibatWidgetArt.trackColor(context)
        val fallbackTitle = context.getString(R.string.w_day_map_title)
        val titleText = widgetData.getString("labelDayMapTitle", fallbackTitle) ?: fallbackTitle
        val dateText = widgetData.getString("dateDisplay", "") ?: ""
        val dayKey = widgetData.getString("dayKey", "") ?: ""
        val nextEpochMs = widgetData.getLong("nextPrayerEpochMs", 0L)
        val remainingMs = (nextEpochMs - System.currentTimeMillis()).coerceAtLeast(0L)

        val raw = widgetData.getString("prayersJson", null)
        val arr = try {
            if (raw.isNullOrBlank()) JSONArray() else JSONArray(raw)
        } catch (_: Throwable) {
            JSONArray()
        }

        val titleBmp = RibatWidgetArt.renderTextBitmap(
            context = context,
            prefs = widgetData,
            text = titleText,
            sizeSp = 16f,
            color = RibatWidgetArt.fgColor(context),
            bold = true,
            maxWidthDp = 160f
        )

        val rowBgNormal = RibatWidgetArt.renderTintedCard(
            context = context,
            fillColor = if (RibatWidgetArt.isDarkMode(context)) 0xFF1D2B26.toInt() else 0xFFF2F6F3.toInt(),
            widthDp = 240f,
            heightDp = 42f,
            radiusDp = 14f
        )
        val rowBgActive = RibatWidgetArt.renderTintedCard(
            context = context,
            fillColor = RibatWidgetArt.withAlpha(accent, 0.16f),
            strokeColor = RibatWidgetArt.withAlpha(accent, 0.55f),
            widthDp = 240f,
            heightDp = 42f,
            radiusDp = 14f
        )

        for (appWidgetId in appWidgetIds) {
            val opts = appWidgetManager.getAppWidgetOptions(appWidgetId)
            val minHeightDp = opts?.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT, 210) ?: 210
            val compactMode = minHeightDp < 180

            // In compact height mode show 3 centered rows around active prayer
            val visibleIndices = if (compactMode && arr.length() >= 3) {
                var activeIdx = 0
                for (i in 0 until arr.length()) {
                    if (arr.optJSONObject(i)?.optBoolean("isActive", false) == true) {
                        activeIdx = i
                        break
                    }
                }
                val start = (activeIdx - 1).coerceIn(0, (arr.length() - 3).coerceAtLeast(0))
                (start until (start + 3)).toSet()
            } else {
                (0 until 5).toSet()
            }

            val views = RemoteViews(context.packageName, R.layout.widget_day_timeline).apply {
                setImageViewBitmap(R.id.iv_daymap_title, titleBmp)
                setTextViewText(R.id.tv_daymap_date, dateText)

                val base = SystemClock.elapsedRealtime() + remainingMs
                setChronometer(R.id.chrono_daymap, base, if (remainingMs > 0L) null else "00:00", remainingMs > 0L)
                setChronometerCountDown(R.id.chrono_daymap, true)
                setTextColor(R.id.chrono_daymap, accent)

                setOnClickPendingIntent(
                    R.id.btn_daymap_add,
                    RibatWidgetIntents.openApp(context, 1000 + appWidgetId, "add_task")
                )

                val lastVisible = visibleIndices.maxOrNull() ?: 4
                val firstVisible = visibleIndices.minOrNull() ?: 0

                for (i in 0 until 5) {
                    val obj = arr.optJSONObject(i)
                    if (obj == null || !visibleIndices.contains(i)) {
                        setViewVisibility(rowIds[i], View.GONE)
                        continue
                    }
                    setViewVisibility(rowIds[i], View.VISIBLE)

                    val phase = obj.optString("phase")
                    val name = obj.optString("name")
                    val time = obj.optString("timeLabel")
                    val summary = obj.optString("tasksSummary")
                    val isPrayed = obj.optBoolean("isPrayed", false)
                    val isActive = obj.optBoolean("isActive", false)
                    val isPast = obj.optBoolean("isPast", false)

                    val prevDone = if (i > 0) {
                        arr.optJSONObject(i - 1)?.let {
                            it.optBoolean("isPrayed", false) || it.optBoolean("isPast", false)
                        } ?: false
                    } else false

                    setImageViewBitmap(
                        nodeIds[i],
                        RibatWidgetArt.renderTimelineNode(
                            context = context,
                            isDone = isPrayed,
                            isActive = isActive,
                            showTopLine = i != firstVisible,
                            showBottomLine = i != lastVisible,
                            topLineDone = prevDone,
                            bottomLineDone = isPrayed || isPast,
                            accent = accent,
                            lineColor = lineColor
                        )
                    )
                    setImageViewBitmap(bgIds[i], if (isActive) rowBgActive else rowBgNormal)
                    setTextViewText(nameIds[i], name)
                    setTextViewText(timeIds[i], time)
                    setTextViewText(tasksIds[i], summary)
                    setImageViewBitmap(
                        checkIds[i],
                        RibatWidgetArt.renderCheckCircle(
                            context = context,
                            checked = isPrayed,
                            active = isActive && !isPrayed,
                            accent = accent,
                            borderColor = RibatWidgetArt.withAlpha(muted, 0.4f),
                            sizeDp = 22f
                        )
                    )
                    setOnClickPendingIntent(
                        rowIds[i],
                        RibatWidgetIntents.togglePrayer(
                            context = context,
                            requestCode = 3000 + appWidgetId * 10 + i,
                            phase = phase,
                            dayKey = dayKey
                        )
                    )
                }

                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(context, 300 + appWidgetId, "home")
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
