import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'counter_getbuilder_page.dart';
import 'counter_obx_page.dart';

/// Halaman awal untuk memilih versi yang ingin dibandingkan.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Praktikum GetX: Counter')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              // Get.to = navigasi tanpa BuildContext.
              onPressed: () => Get.to(() => const CounterObxPage()),
              child: const Text('Versi 1: Obx (Reaktif)'),
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: () => Get.to(() => const CounterGetBuilderPage()),
              child: const Text('Versi 2: GetBuilder (Manual)'),
            ),
          ],
        ),
      ),
    );
  }
}