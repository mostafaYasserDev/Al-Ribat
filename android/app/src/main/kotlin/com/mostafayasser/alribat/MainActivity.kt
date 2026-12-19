package com.mostafayasser.alribat

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream

class MainActivity : FlutterFragmentActivity() {
    companion object {
        private const val CHANNEL = "com.mostafayasser.alribat/incoming_file"
        // Hard native byte cap matching ProjectSharePackage.maxRawJsonBytes (512 KB).
        private const val MAX_FILE_BYTES = 512 * 1024
    }

    private var fileChannel: MethodChannel? = null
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
    }

    override fun onCreate(savedInstanceState: Bundle?) {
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
