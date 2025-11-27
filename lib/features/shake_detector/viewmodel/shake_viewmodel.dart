import 'package:flutter/material.dart';
import 'package:shake_detector/core/channels/event_channel_service.dart';
import 'package:shake_detector/core/channels/method_channel_service.dart';
import 'package:shake_detector/features/shake_detector/model/shake_data.dart';

class ShakeViewmodel with ChangeNotifier {
  final _event = EventChannelService();
  final _method = MethodChannelService();
  bool shaking = false;
  ShakeData? lastShake;
  void startListening() {
    _event.shakeStream.listen((event) {
      lastShake = ShakeData.fromEvent(event);
      if (lastShake!.isShake) {
        shaking = true;
        notifyListeners();
        _method.stopVibrating();
        _method.startRinging();
      }
    });
  }

  void stopAlarm() {
    shaking = false;
    notifyListeners();
    _method.stopVibrating();
    _method.stopRinging();
  }
}
