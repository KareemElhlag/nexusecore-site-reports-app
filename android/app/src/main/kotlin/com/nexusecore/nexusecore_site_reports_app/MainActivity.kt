package com.nexusecore.nexusecore_site_reports_app

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.speech.RecognitionListener
import android.speech.RecognizerIntent
import android.speech.SpeechRecognizer
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var speech: SpeechRecognizer? = null
    private var pending: Pair<String, MethodChannel.Result>? = null
    private lateinit var channel: MethodChannel
    private val recordingPermission = 8264

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "nexusecore/site_reports_speech")
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "start" -> {
                    val locale = call.arguments as? String
                    if (locale !in setOf("ar-SA", "en-US") || pending != null || speech != null || !supportsSpeech()) {
                        result.success(false)
                    } else if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
                        pending = Pair(locale!!, result)
                        requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), recordingPermission)
                    } else {
                        result.success(startLocal(locale!!))
                    }
                }
                "stop" -> { speech?.stopListening(); result.success(null) }
                "cancel" -> { pending?.second?.success(false); pending = null; closeSpeech(); result.success(null) }
                else -> result.notImplemented()
            }
        }
    }

    private fun supportsSpeech(): Boolean = Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
        SpeechRecognizer.isOnDeviceRecognitionAvailable(this)

    private fun startLocal(locale: String): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S || !supportsSpeech()) return false
        return try {
            speech = SpeechRecognizer.createOnDeviceSpeechRecognizer(this).apply {
                setRecognitionListener(object : RecognitionListener {
                    override fun onReadyForSpeech(params: Bundle?) {}
                    override fun onBeginningOfSpeech() {}
                    override fun onRmsChanged(rmsdB: Float) {}
                    override fun onBufferReceived(buffer: ByteArray?) {}
                    override fun onEndOfSpeech() {}
                    override fun onError(error: Int) { channel.invokeMethod("error", error); closeSpeech() }
                    override fun onResults(results: Bundle?) { reportText(results); channel.invokeMethod("done", null); closeSpeech() }
                    override fun onPartialResults(partialResults: Bundle?) { reportText(partialResults) }
                    override fun onEvent(eventType: Int, params: Bundle?) {}
                })
            }
            speech?.startListening(Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH).apply {
                putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM)
                putExtra(RecognizerIntent.EXTRA_LANGUAGE, locale)
                putExtra(RecognizerIntent.EXTRA_PREFER_OFFLINE, true)
                putExtra(RecognizerIntent.EXTRA_PARTIAL_RESULTS, true)
            })
            true
        } catch (_: Exception) {
            closeSpeech()
            false
        }
    }

    private fun reportText(bundle: Bundle?) {
        bundle?.getStringArrayList(SpeechRecognizer.RESULTS_RECOGNITION)?.firstOrNull()?.let {
            channel.invokeMethod("text", it)
        }
    }
    private fun closeSpeech() {
        speech?.destroy()
        speech = null
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == recordingPermission) {
            val command = pending
            pending = null
            command?.second?.success(grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED && startLocal(command.first))
        }
    }

    override fun onStop() {
        if (speech != null) { closeSpeech(); channel.invokeMethod("done", null) }
        super.onStop()
    }
}
