import 'package:flutter/services.dart';

class MethodChannelService {
  static const MethodChannel _methodChannel =
      MethodChannel("shake_method_channel");
  Future<void> startVibrating() async {
    try {
      await _methodChannel.invokeMethod("startVibrating");
    } on PlatformException catch (e) {
      print('startVibrating failed: ${e.message}');
    }
  }

  Future<void> stopVibrating() async {
    try {
      await _methodChannel.invokeMethod("stopVibrating");
    } on PlatformException catch (e) {
      print('stopVibrating failed: ${e.message}');
    }
  }

  Future<void> startRinging() async {
    try {
      await _methodChannel.invokeMethod("startRinging");
    } on PlatformException catch (e) {
      print('startRinging failed: ${e.message}');
    }
  }

  Future<void> stopRinging() async {
    try {
      await _methodChannel.invokeMethod("stopRinging");
    } on PlatformException catch (e) {
      print('stopRinging failed: ${e.message}');
    }
  }
}
