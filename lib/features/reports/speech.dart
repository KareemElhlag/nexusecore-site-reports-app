import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:speech_to_text/speech_to_text.dart';

class LocalSpeech {
  final _speech = SpeechToText();
  static const _channel = MethodChannel('nexusecore/site_reports_speech');
  bool _nativeActive = false;
  bool _iosInitialized = false;
  bool get supported =>
      !kIsWeb &&
      [
        TargetPlatform.android,
        TargetPlatform.iOS,
      ].contains(defaultTargetPlatform);
  Future<bool> start(
    String language, {
    required void Function(String) text,
    required void Function() stopped,
    required void Function() failed,
  }) async {
    if (!supported) return false;
    if (defaultTargetPlatform == TargetPlatform.android) {
      // The generic plugin falls back to the system recognizer when on-device
      // mode is unavailable on Android. Use a recognizer with no fallback instead.
      _channel.setMethodCallHandler((call) async {
        if (!_nativeActive) return;
        switch (call.method) {
          case 'text':
            text(call.arguments as String);
          case 'done':
            _nativeActive = false;
            stopped();
          case 'error':
            _nativeActive = false;
            failed();
        }
      });
      _nativeActive = true;
      if (await _channel.invokeMethod<bool>(
            'start',
            language == 'ar' ? 'ar-SA' : 'en-US',
          ) !=
          true) {
        _nativeActive = false;
        return false;
      }
      return true;
    }
    _iosInitialized = await _speech.initialize(
      onStatus: (status) {
        if (status == SpeechToText.doneStatus ||
            status == SpeechToText.notListeningStatus) {
          stopped();
        }
      },
      onError: (_) => failed(),
    );
    if (!_iosInitialized) return false;
    final locales = await _speech.locales();
    final available = locales
        .where(
          (l) =>
              l.localeId.toLowerCase().split(RegExp('[-_]')).first == language,
        )
        .toList();
    if (available.isEmpty) return false;
    final preferred = language == 'ar' ? 'ar-sa' : 'en-us';
    final locale =
        available
            .where(
              (l) => l.localeId.toLowerCase().replaceAll('_', '-') == preferred,
            )
            .firstOrNull ??
        available.first;
    await _speech.listen(
      listenOptions: SpeechListenOptions(
        localeId: locale.localeId,
        listenFor: const Duration(seconds: 55),
        pauseFor: const Duration(seconds: 4),
        onDevice: true,
        partialResults: true,
        cancelOnError: true,
        autoPunctuation: true,
      ),
      onResult: (result) {
        if (result.recognizedWords.trim().isNotEmpty) {
          text(result.recognizedWords);
        }
      },
    );
    return true;
  }

  Future<void> stop() async {
    if (_nativeActive) {
      await _channel.invokeMethod<void>('stop');
    }
    if (_iosInitialized) {
      await _speech.stop();
    }
  }

  Future<void> close() async {
    if (defaultTargetPlatform == TargetPlatform.android && !kIsWeb) {
      _channel.setMethodCallHandler(null);
      if (_nativeActive) {
        _nativeActive = false;
        await _channel.invokeMethod<void>('cancel');
      }
    }
    if (_iosInitialized) {
      await _speech.cancel();
    }
  }
}
