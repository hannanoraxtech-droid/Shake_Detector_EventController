class ShakeData {
  final bool isShake;
  final DateTime timestamp;

  ShakeData({required this.isShake, required this.timestamp});
  factory ShakeData.fromEvent(dynamic event) {
    return ShakeData(
      isShake: event == "shake",
      timestamp: DateTime.now(),
    );
  }
}
