package com.mostafayasser.alribat.widgets

import android.appwidget.AppWidgetManager
import android.content.BroadcastReceiver
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import com.mostafayasser.alribat.HabitsWidgetProvider
import es.antonborri.home_widget.HomeWidgetPlugin
import org.json.JSONArray
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Handles instant (<10ms) optimistic widget interactions on the home screen
 * without launching a heavy Flutter isolate on every tap.
 *
 * Writes pending confirmations to `SharedPreferences` so the app
 * seamlessly merges them into Hive when opened or refreshed.
 */
class RibatWidgetActionReceiver : BroadcastReceiver() {

    override fun onReceive(context: Context, intent: Intent) {
        val widgetPrefs = HomeWidgetPlugin.getData(context)
        val liveDayKey = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())
        val storedDayKey = widgetPrefs.getString("dayKey", "") ?: ""
        if (storedDayKey != liveDayKey) {
            // Do not flip yesterday's stale prayer/task flags under today's date.
            // Refresh widgets to show current state and let the app re-sync when opened.
            refreshProvider(context, PrayerStripWidgetProvider::class.java)
            refreshProvider(context, HabitsWidgetProvider::class.java)
            refreshProvider(context, DayTimelineWidgetProvider::class.java)
            refreshProvider(context, ActivePhaseHeroWidgetProvider::class.java)
            refreshProvider(context, DailyRingsWidgetProvider::class.java)
            return
        }
        val dayKey = liveDayKey

        when (intent.action) {
            RibatWidgetIntents.ACTION_TOGGLE_PRAYER -> {
                val phase = intent.getStringExtra(RibatWidgetIntents.EXTRA_PHASE) ?: return
                togglePrayerOptimistically(context, widgetPrefs, phase, dayKey)
                refreshProvider(context, PrayerStripWidgetProvider::class.java)
                refreshProvider(context, DayTimelineWidgetProvider::class.java)
                refreshProvider(context, DailyRingsWidgetProvider::class.java)
            }
            RibatWidgetIntents.ACTION_TOGGLE_TASK -> {
                val taskId = intent.getStringExtra(RibatWidgetIntents.EXTRA_TASK_ID) ?: return
                toggleTaskOptimistically(context, widgetPrefs, taskId, dayKey)
                refreshProvider(context, HabitsWidgetProvider::class.java)
                refreshProvider(context, DayTimelineWidgetProvider::class.java)
                refreshProvider(context, ActivePhaseHeroWidgetProvider::class.java)
                refreshProvider(context, DailyRingsWidgetProvider::class.java)
            }
        }
    }

    private fun togglePrayerOptimistically(
        context: Context,
        widgetPrefs: android.content.SharedPreferences,
        phase: String,
        dayKey: String
    ) {
        val raw = widgetPrefs.getString("prayersJson", null) ?: return
        val arr = try {
            JSONArray(raw)
        } catch (_: Throwable) {
            return
        }
        var prayedCount = 0
        var becamePrayed = false
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            if (obj.optString("phase") == phase) {
                val next = !obj.optBoolean("isPrayed", false)
                obj.put("isPrayed", next)
                becamePrayed = next
            }
            if (obj.optBoolean("isPrayed", false)) prayedCount++
        }
        widgetPrefs.edit()
            .putString("prayersJson", arr.toString())
            .putInt("prayedCount", prayedCount)
            .apply()

        appendNativeQueue(
            widgetPrefs,
            "nativePendingPrayers",
            "$dayKey|$phase|${if (becamePrayed) "1" else "0"}"
        )
    }

    private fun toggleTaskOptimistically(
        context: Context,
        widgetPrefs: android.content.SharedPreferences,
        taskId: String,
        dayKey: String
    ) {
        val raw = widgetPrefs.getString("tasksJson", null) ?: return
        val arr = try {
            JSONArray(raw)
        } catch (_: Throwable) {
            return
        }
        var delta = 0
        var wantDone = false
        var found = false
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            if (obj.optString("id") == taskId) {
                found = true
                wantDone = !obj.optBoolean("isDone", false)
                obj.put("isDone", wantDone)
                delta = if (wantDone) 1 else -1
                break
            }
        }
        var clearedHero = false
        if (!found) {
            // If triggered from ActivePhaseHero for a task outside the top 6, treat as marking done once.
            val heroId = widgetPrefs.getString("heroTaskId", "") ?: ""
            if (heroId == taskId) {
                wantDone = true
                delta = 1
                clearedHero = true
            } else {
                return
            }
        }
        val prevDone = widgetPrefs.getInt("completedHabits", 0)
        val total = widgetPrefs.getInt("totalHabits", 0)
        val newDone = (prevDone + delta).coerceIn(0, total.coerceAtLeast(0))

        val editor = widgetPrefs.edit()
            .putString("tasksJson", arr.toString())
            .putInt("completedHabits", newDone)
        if (clearedHero) {
            editor.remove("heroTaskId").remove("heroTaskTitle")
        }
        editor.apply()

        appendNativeQueue(
            widgetPrefs,
            "nativePendingTasks",
            "$dayKey|$taskId|${if (wantDone) "1" else "0"}"
        )
    }

    private fun appendNativeQueue(
        prefs: android.content.SharedPreferences,
        key: String,
        entry: String
    ) {
        val existing = prefs.getString(key, null)
        val arr = try {
            if (existing.isNullOrBlank()) JSONArray() else JSONArray(existing)
        } catch (_: Throwable) {
            JSONArray()
        }
        arr.put(entry)
        prefs.edit().putString(key, arr.toString()).apply()
    }

    private fun refreshProvider(context: Context, cls: Class<*>) {
        val mgr = AppWidgetManager.getInstance(context)
        val ids = mgr.getAppWidgetIds(ComponentName(context, cls))
        if (ids.isEmpty()) return
        val updateIntent = Intent(context, cls).apply {
            action = AppWidgetManager.ACTION_APPWIDGET_UPDATE
            putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids)
        }
        context.sendBroadcast(updateIntent)
    }
}
