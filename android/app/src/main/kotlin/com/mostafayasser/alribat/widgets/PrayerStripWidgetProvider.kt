package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import com.mostafayasser.alribat.R
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONArray

/**
 * Widget #2: 5-Prayer Strip with instant tap-to-confirm ("صليت ✓").
 */
class PrayerStripWidgetProvider : HomeWidgetProvider() {

    private val slotIds = intArrayOf(
        R.id.prayer_slot_0, R.id.prayer_slot_1, R.id.prayer_slot_2,
        R.id.prayer_slot_3, R.id.prayer_slot_4
    )
    private val bgIds = intArrayOf(
        R.id.prayer_bg_0, R.id.prayer_bg_1, R.id.prayer_bg_2,
        R.id.prayer_bg_3, R.id.prayer_bg_4
    )
    private val nameIds = intArrayOf(
        R.id.prayer_name_0, R.id.prayer_name_1, R.id.prayer_name_2,
        R.id.prayer_name_3, R.id.prayer_name_4
    )
    private val timeIds = intArrayOf(
        R.id.prayer_time_0, R.id.prayer_time_1, R.id.prayer_time_2,
        R.id.prayer_time_3, R.id.prayer_time_4
    )
    private val checkIds = intArrayOf(
        R.id.prayer_check_0, R.id.prayer_check_1, R.id.prayer_check_2,
        R.id.prayer_check_3, R.id.prayer_check_4
    )

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val accent = RibatWidgetArt.accentColor(context, widgetData)
        val muted = RibatWidgetArt.mutedColor(context)
        val fallbackTitle = context.getString(R.string.w_prayers_title)
        val titleText = widgetData.getString("labelPrayersTitle", fallbackTitle) ?: fallbackTitle
        val subText = widgetData.getString("labelPrayersSubtitle", "") ?: ""
        val dayKey = widgetData.getString("dayKey", "") ?: ""
        val raw = widgetData.getString("prayersJson", null)
        val arr = try {
            if (raw.isNullOrBlank()) JSONArray() else JSONArray(raw)
        } catch (_: Throwable) {
            JSONArray()
        }
        val prayedCount = widgetData.getInt("prayedCount", 0)

        val titleBmp = RibatWidgetArt.renderTextBitmap(
            context = context,
            prefs = widgetData,
            text = titleText,
            sizeSp = 15f,
            color = RibatWidgetArt.fgColor(context),
            bold = true,
            maxWidthDp = 190f
        )

        val cardBgNormal = RibatWidgetArt.renderTintedCard(
            context = context,
            fillColor = if (RibatWidgetArt.isDarkMode(context)) 0xFF1D2B26.toInt() else 0xFFF2F6F3.toInt(),
            widthDp = 64f,
            heightDp = 76f,
            radiusDp = 14f
        )
        val cardBgActive = RibatWidgetArt.renderTintedCard(
            context = context,
            fillColor = RibatWidgetArt.withAlpha(accent, 0.16f),
            strokeColor = RibatWidgetArt.withAlpha(accent, 0.55f),
            widthDp = 64f,
            heightDp = 76f,
            radiusDp = 14f
        )

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_prayer_strip).apply {
                setImageViewBitmap(R.id.iv_strip_title, titleBmp)
                setTextViewText(R.id.tv_strip_subtitle, subText)
                setTextViewText(R.id.tv_strip_counter, "$prayedCount / 5")
                setTextColor(R.id.tv_strip_counter, accent)

                for (i in 0 until 5) {
                    val obj = arr.optJSONObject(i)
                    if (obj == null) {
                        setViewVisibility(slotIds[i], View.INVISIBLE)
                        continue
                    }
                    setViewVisibility(slotIds[i], View.VISIBLE)
                    val phase = obj.optString("phase")
                    val name = obj.optString("name")
                    val time = obj.optString("timeLabel")
                    val isPrayed = obj.optBoolean("isPrayed", false)
                    val isActive = obj.optBoolean("isActive", false)

                    setImageViewBitmap(bgIds[i], if (isActive) cardBgActive else cardBgNormal)
                    setTextViewText(nameIds[i], name)
                    setTextViewText(timeIds[i], time)
                    setImageViewBitmap(
                        checkIds[i],
                        RibatWidgetArt.renderCheckCircle(
                            context = context,
                            checked = isPrayed,
                            active = isActive && !isPrayed,
                            accent = accent,
                            borderColor = RibatWidgetArt.withAlpha(muted, 0.45f),
                            sizeDp = 22f
                        )
                    )
                    setOnClickPendingIntent(
                        slotIds[i],
                        RibatWidgetIntents.togglePrayer(
                            context = context,
                            requestCode = 2000 + appWidgetId * 10 + i,
                            phase = phase,
                            dayKey = dayKey
                        )
                    )
                }

                setOnClickPendingIntent(
                    R.id.widget_root,
                    RibatWidgetIntents.openApp(context, 200 + appWidgetId, "home")
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
