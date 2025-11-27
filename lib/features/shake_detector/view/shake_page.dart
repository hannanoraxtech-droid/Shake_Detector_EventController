import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shake_detector/features/shake_detector/viewmodel/shake_viewmodel.dart';

class ShakePage extends StatelessWidget {
  const ShakePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Shake Detector Alaem"),
        ),
        body: Consumer<ShakeViewmodel>(
          builder: (context, vm, _) {
            return Center(
              child: vm.shaking
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Shake Detected!",
                          style: TextStyle(fontSize: 30, color: Colors.red),
                        ),
                        ElevatedButton(
                            onPressed: vm.stopAlarm,
                            child: const Text("Stop!!"))
                      ],
                    )
                  : const Text(
                      "Shake your Phone.....",
                      style: TextStyle(fontSize: 24),
                    ),
            );
          },
        ));
  }
}
