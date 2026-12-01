
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../widgets/counter_display.dart';
import '../widgets/counter_buttons.dart';

class GetBuilderCounterPage extends StatelessWidget {
  const GetBuilderCounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CounterController>();

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Versi 2 - Simple State Management',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Menggunakan GetBuilder dan update()',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.blueGrey),
            ),

            const SizedBox(height: 35),

            // GetBuilder hanya rebuild ketika update() dipanggil.
            GetBuilder<CounterController>(
              builder: (controller) {
                return CounterDisplay(
                  value: controller.builderCounter,
                );
              },
            ),

            const SizedBox(height: 35),

            CounterButtons(
              onAdd: controller.addGetBuilder,
              onSubtract: controller.subtractGetBuilder,
              onReset: controller.confirmResetGetBuilder,
            ),

            const SizedBox(height: 25),

            const Text(
              'UI diperbarui secara manual melalui update().',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.blueGrey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
