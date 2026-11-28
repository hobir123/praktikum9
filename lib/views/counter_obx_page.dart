import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import 'counter_widgets.dart';

/// Versi 1: GetxController + .obs + Obx (reaktif otomatis, tanpa setState).
class CounterObxPage extends StatelessWidget {
  const CounterObxPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.put membuat & mendaftarkan controller sekali.
    final controller = Get.put(CounterController());

    return Scaffold(
      appBar: AppBar(title: const Text('Counter - Obx')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Nilai counter (otomatis update):'),
            // Hanya bagian dalam Obx yang rebuild saat count berubah.
            Obx(() => CounterDisplay(value: controller.count.value)),
            const SizedBox(height: 24),
            CounterButtons(
              onIncrement: controller.increment,
              onDecrement: controller.decrement,
              onReset: controller.reset,
            ),
          ],
        ),
      ),
    );
  }
}