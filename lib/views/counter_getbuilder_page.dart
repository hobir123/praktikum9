import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_builder_controller.dart';
import 'counter_widgets.dart';

/// Versi 2: GetBuilder (manual). Controller harus memanggil update().
///
/// Perbandingan singkat:
/// - Obx        : otomatis rebuild saat variabel .obs berubah.
/// - GetBuilder : rebuild hanya saat update() dipanggil manual.
class CounterGetBuilderPage extends StatelessWidget {
  const CounterGetBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter - GetBuilder')),
      body: Center(
        // init membuat controller otomatis saat pertama kali dibutuhkan.
        child: GetBuilder<CounterBuilderController>(
          init: CounterBuilderController(),
          builder: (controller) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Nilai counter (update() manual):'),
                CounterDisplay(value: controller.count),
                const SizedBox(height: 24),
                CounterButtons(
                  onIncrement: controller.increment,
                  onDecrement: controller.decrement,
                  onReset: controller.reset,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}