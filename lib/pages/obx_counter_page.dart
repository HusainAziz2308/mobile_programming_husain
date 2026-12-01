
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../widgets/counter_display.dart';
import '../widgets/counter_buttons.dart';

class ObxCounterPage extends StatelessWidget {
  const ObxCounterPage({super.key});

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
              'Versi 1 - Reactive State Management',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Menggunakan Obx dan reactive variable (.obs)',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.blueGrey),
            ),

            const SizedBox(height: 35),

            // Obx memantau perubahan reactiveCounter.
            Obx(
              () => CounterDisplay(
                value: controller.reactiveCounter.value,
              ),
            ),

            const SizedBox(height: 35),

            CounterButtons(
              onAdd: controller.addObx,
              onSubtract: controller.subtractObx,
              onReset: controller.confirmResetObx,
            ),

            const SizedBox(height: 25),

            const Text(
              'UI diperbarui otomatis ketika nilai .obs berubah.',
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
