package com.mostafayasser.alribat.widgets

import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.net.Uri
import com.mostafayasser.alribat.MainActivity

/**
 * Safe PendingIntent factory (`FLAG_IMMUTABLE`) shared by all Al-Ribat widgets.
 */
object RibatWidgetIntents {
    const val ACTION_TOGGLE_PRAYER = "com.mostafayasser.alribat.widget.TOGGLE_PRAYER"
    const val ACTION_TOGGLE_TASK = "com.mostafayasser.alribat.widget.TOGGLE_TASK"

    const val EXTRA_PHASE = "extra_phase"
    const val EXTRA_TASK_ID = "extra_task_id"
    const val EXTRA_DAY_KEY = "extra_day_key"

    fun openApp(context: Context, requestCode: Int, route: String = "home"): PendingIntent {
        val intent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
            data = Uri.parse("ribat://app/$route")
        }
        return PendingIntent.getActivity(
            context,
            requestCode,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    fun togglePrayer(
        context: Context,
        requestCode: Int,
        phase: String,
        dayKey: String
    ): PendingIntent {
        val intent = Intent(context, RibatWidgetActionReceiver::class.java).apply {
            action = ACTION_TOGGLE_PRAYER
            putExtra(EXTRA_PHASE, phase)
            putExtra(EXTRA_DAY_KEY, dayKey)
        }
        return PendingIntent.getBroadcast(
            context,
            requestCode,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    fun toggleTask(
        context: Context,
        requestCode: Int,
        taskId: String,
        dayKey: String
    ): PendingIntent {
        val intent = Intent(context, RibatWidgetActionReceiver::class.java).apply {
            action = ACTION_TOGGLE_TASK
            putExtra(EXTRA_TASK_ID, taskId)
            putExtra(EXTRA_DAY_KEY, dayKey)
        }
        return PendingIntent.getBroadcast(
            context,
            requestCode,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }
}
