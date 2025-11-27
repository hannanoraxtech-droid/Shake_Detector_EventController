import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shake_detector/features/shake_detector/view/shake_page.dart';
import 'package:shake_detector/features/shake_detector/viewmodel/shake_viewmodel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ShakeViewmodel()..startListening(),
        ),
      ],
      child: const MaterialApp(
        title: "Shake Detector Alarm",
        debugShowCheckedModeBanner: false,
        home: ShakePage(),
      ),
    );
  }
}
