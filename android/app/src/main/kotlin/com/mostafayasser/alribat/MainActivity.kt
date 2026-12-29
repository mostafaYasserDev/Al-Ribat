package com.mostafayasser.alribat

import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.ContentValues
import android.content.Intent
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.media.Ringtone
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.MediaStore
import androidx.core.view.WindowCompat
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.io.File

class MainActivity : FlutterFragmentActivity() {
    companion object {
        private const val CHANNEL = "com.mostafayasser.alribat/incoming_file"
        private const val SOUND_CHANNEL = "com.mostafayasser.alribat/sound_channel"
        // Hard native byte cap matching ProjectSharePackage.maxRawJsonBytes (512 KB).
        private const val MAX_FILE_BYTES = 512 * 1024
        private const val MAX_SOUND_BYTES = 10 * 1024 * 1024
    }

    private var fileChannel: MethodChannel? = null
    private var previewPlayer: MediaPlayer? = null
    private var previewRingtone: Ringtone? = null
    private var pendingPayload: String? = null
    private var pendingError: String? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        fileChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).also { ch ->
            ch.setMethodCallHandler { call, result ->
                when (call.method) {
                    "consumePendingFile" -> {
                        val payload = pendingPayload
                        val error = pendingError
                        pendingPayload = null
                        pendingError = null
                        if (payload != null) {
                            result.success(mapOf("content" to payload))
                        } else if (error != null) {
                            result.success(mapOf("error" to error))
                        } else {
                            result.success(null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SOUND_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "previewSound" -> {
                    val rawName = call.argument<String>("rawName")
                    val uriStr = call.argument<String>("uri")
                    val isSystem = call.argument<Boolean>("isSystem") ?: false
                    try {
                        previewSound(rawName, uriStr, isSystem)
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("PREVIEW_FAILED", e.message, null)
                    }
                }
                "stopPreview" -> {
                    stopPreview()
                    result.success(true)
                }
                "importCustomSound" -> {
                    val sourcePath = call.argument<String>("sourcePath")
                    val category = call.argument<String>("category") ?: "prayer"
                    val displayName = call.argument<String>("displayName") ?: "custom_sound"
                    val channelId = call.argument<String>("channelId")
                    val channelName = call.argument<String>("channelName") ?: "Al-Ribat"
                    val oldChannelId = call.argument<String>("oldChannelId")
                    val importance = call.argument<Int>("importance") ?: NotificationManager.IMPORTANCE_HIGH
                    if (sourcePath.isNullOrBlank() || channelId.isNullOrBlank()) {
                        result.error("INVALID_ARGS", "sourcePath and channelId are required", null)
                    } else {
                        try {
                            val savedUri = importCustomSoundToMediaStore(sourcePath, category, displayName)
                            createCustomSoundChannel(
                                channelId = channelId,
                                channelName = channelName,
                                oldChannelId = oldChannelId,
                                soundUri = savedUri,
                                importance = importance
                            )
                            result.success(savedUri.toString())
                        } catch (e: Exception) {
                            result.error("IMPORT_FAILED", e.message, null)
                        }
                    }
                }
                "createSoundChannel" -> {
                    val channelId = call.argument<String>("channelId")
                    val channelName = call.argument<String>("channelName") ?: "Al-Ribat"
                    val oldChannelId = call.argument<String>("oldChannelId")
                    val rawName = call.argument<String>("rawName")
                    val uriStr = call.argument<String>("uri")
                    val isSilent = call.argument<Boolean>("isSilent") ?: false
                    val importance = call.argument<Int>("importance") ?: NotificationManager.IMPORTANCE_HIGH
                    if (channelId.isNullOrBlank()) {
                        result.error("INVALID_ARGS", "channelId is required", null)
                    } else {
                        try {
                            val uri: Uri? = when {
                                isSilent -> null
                                !uriStr.isNullOrBlank() -> Uri.parse(uriStr)
                                !rawName.isNullOrBlank() -> Uri.parse("android.resource://$packageName/raw/$rawName")
                                else -> RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
                            }
                            createCustomSoundChannel(
                                channelId = channelId,
                                channelName = channelName,
                                oldChannelId = oldChannelId,
                                soundUri = uri,
                                importance = importance,
                                enableVibration = true
                            )
                            result.success(true)
                        } catch (e: Exception) {
                            result.error("CHANNEL_FAILED", e.message, null)
                        }
                    }
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onDestroy() {
        stopPreview()
        super.onDestroy()
    }

    private fun stopPreview() {
        try {
            previewPlayer?.stop()
        } catch (_: Exception) {}
        try {
            previewPlayer?.release()
        } catch (_: Exception) {}
        previewPlayer = null
        try {
            previewRingtone?.stop()
        } catch (_: Exception) {}
        previewRingtone = null
    }

    private fun previewSound(rawName: String?, uriStr: String?, isSystem: Boolean) {
        stopPreview()
        if (isSystem) {
            val defaultUri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
            previewRingtone = RingtoneManager.getRingtone(this, defaultUri)
            previewRingtone?.play()
            return
        }
        val uri: Uri = when {
            !uriStr.isNullOrBlank() -> Uri.parse(uriStr)
            !rawName.isNullOrBlank() -> Uri.parse("android.resource://$packageName/raw/$rawName")
            else -> return
        }
        val attrs = AudioAttributes.Builder()
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .setUsage(AudioAttributes.USAGE_NOTIFICATION)
            .build()
        val player = MediaPlayer()
        try {
            player.apply {
                setAudioAttributes(attrs)
                setDataSource(this@MainActivity, uri)
                setOnCompletionListener { mp ->
                    mp.release()
                    if (previewPlayer === mp) previewPlayer = null
                }
                prepare()
                start()
            }
            previewPlayer = player
        } catch (e: Exception) {
            try {
                player.release()
            } catch (_: Exception) {}
            throw e
        }
    }

    private fun importCustomSoundToMediaStore(
        sourcePath: String,
        category: String,
        displayName: String
    ): Uri {
        val srcFile = File(sourcePath)
        if (!srcFile.exists() || srcFile.length() == 0L) {
            throw IllegalArgumentException("Audio file missing or empty")
        }
        if (srcFile.length() > MAX_SOUND_BYTES) {
            throw IllegalArgumentException("Audio file exceeds 10 MB limit")
        }
        val ext = srcFile.extension.lowercase().ifBlank { "mp3" }
        val mime = when (ext) {
            "ogg" -> "audio/ogg"
            "wav" -> "audio/wav"
            "m4a" -> "audio/mp4"
            else -> "audio/mpeg"
        }
        val safeName = "AlRibat_${category}_${System.currentTimeMillis()}.$ext"
        val cleanTitle = displayName.substringBeforeLast('.').take(60).ifBlank { "Al-Ribat $category" }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val values = ContentValues().apply {
                put(MediaStore.Audio.Media.DISPLAY_NAME, safeName)
                put(MediaStore.Audio.Media.TITLE, cleanTitle)
                put(MediaStore.Audio.Media.MIME_TYPE, mime)
                put(MediaStore.Audio.Media.IS_NOTIFICATION, 1)
                put(MediaStore.Audio.Media.RELATIVE_PATH, "Notifications/AlRibat")
                put(MediaStore.Audio.Media.IS_PENDING, 1)
            }
            val collection = MediaStore.Audio.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)
            val itemUri = contentResolver.insert(collection, values)
                ?: throw IllegalStateException("Failed to create MediaStore audio entry")
            try {
                contentResolver.openOutputStream(itemUri)?.use { out ->
                    srcFile.inputStream().use { input -> input.copyTo(out) }
                } ?: throw IllegalStateException("Failed to open MediaStore output stream")
                values.clear()
                values.put(MediaStore.Audio.Media.IS_PENDING, 0)
                contentResolver.update(itemUri, values, null, null)
                return itemUri
            } catch (e: Exception) {
                try {
                    contentResolver.delete(itemUri, null, null)
                } catch (_: Exception) {}
                throw e
            }
        } else {
            val dir = File(filesDir, "notification_sounds").apply { mkdirs() }
            val dest = File(dir, safeName)
            srcFile.copyTo(dest, overwrite = true)
            return Uri.fromFile(dest)
        }
    }

    private fun createCustomSoundChannel(
        channelId: String,
        channelName: String,
        oldChannelId: String?,
        soundUri: Uri?,
        importance: Int,
        enableVibration: Boolean = true
    ) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val nm = getSystemService(NOTIFICATION_SERVICE) as NotificationManager
        if (!oldChannelId.isNullOrBlank() && oldChannelId != channelId) {
            try {
                nm.deleteNotificationChannel(oldChannelId)
            } catch (_: Exception) {}
        }
        val channel = NotificationChannel(channelId, channelName, importance).apply {
            enableVibration(enableVibration)
            if (soundUri != null) {
                val attrs = AudioAttributes.Builder()
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                    .setUsage(AudioAttributes.USAGE_NOTIFICATION)
                    .build()
                setSound(soundUri, attrs)
            } else {
                setSound(null, null)
            }
        }
        nm.createNotificationChannel(channel)
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        WindowCompat.setDecorFitsSystemWindows(window, false)
        super.onCreate(savedInstanceState)
        handleIncomingIntent(intent, pushImmediately = false)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        handleIncomingIntent(intent, pushImmediately = true)
    }

    private fun handleIncomingIntent(intent: Intent?, pushImmediately: Boolean) {
        if (intent?.action != Intent.ACTION_VIEW) return
        val uri: Uri = intent.data ?: return
        if (uri.scheme != "content" && uri.scheme != "file") return

        try {
            val content = readBoundedUtf8(uri)
            if (content == null) {
                dispatchError("too_large", pushImmediately)
            } else {
                dispatchContent(content, pushImmediately)
            }
        } catch (_: Exception) {
            dispatchError("invalid", pushImmediately)
        }
    }

    private fun readBoundedUtf8(uri: Uri): String? {
        contentResolver.openInputStream(uri)?.use { stream ->
            val out = ByteArrayOutputStream()
            val buffer = ByteArray(8192)
            var total = 0
            while (true) {
                val read = stream.read(buffer)
                if (read <= 0) break
                total += read
                if (total > MAX_FILE_BYTES) {
                    return null
                }
                out.write(buffer, 0, read)
            }
            return out.toString(Charsets.UTF_8.name())
        }
        throw IllegalStateException("unable to open stream")
    }

    private fun dispatchContent(content: String, pushImmediately: Boolean) {
        val ch = fileChannel
        if (pushImmediately && ch != null) {
            ch.invokeMethod("onIncomingFile", mapOf("content" to content))
        } else {
            pendingPayload = content
            pendingError = null
        }
    }

    private fun dispatchError(code: String, pushImmediately: Boolean) {
        val ch = fileChannel
        if (pushImmediately && ch != null) {
            ch.invokeMethod("onIncomingFile", mapOf("error" to code))
        } else {
            pendingPayload = null
            pendingError = code
        }
    }
}
