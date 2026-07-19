import 'package:flutter/services.dart';

/// Bridge between Flutter and native Android for a REAL BroadcastReceiver.
/// Flutter sends a message -> native code fires an actual Android broadcast
/// (Intent) -> a native BroadcastReceiver catches it -> sends it back here.
class BroadcastChannel {
  static const MethodChannel _channel =
  MethodChannel('com.example.a2_489/broadcast');

  /// Set this before calling sendBroadcast; it fires when the native
  /// BroadcastReceiver actually catches the broadcast.
  static void Function(String message)? onMessageReceived;

  static void init() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onBroadcastReceived') {
        final String message = call.arguments as String;
        onMessageReceived?.call(message);
      }
    });
  }

  static Future<void> sendBroadcast(String message) async {
    await _channel.invokeMethod('sendBroadcast', {'message': message});
  }
}