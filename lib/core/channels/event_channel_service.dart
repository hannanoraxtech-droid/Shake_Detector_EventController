import 'package:flutter/services.dart';

class EventChannelService {
  static const EventChannel _eventChannel = EventChannel("shake_event_channel");
  Stream<dynamic> get shakeStream => _eventChannel.receiveBroadcastStream();
}
