import 'package:get/get.dart';

import '../utils/counter_feedback.dart';

/// Controller versi REAKTIF (.obs + Obx).
/// Tidak ada setState() sama sekali, dan tidak perlu memanggil update().
class CounterController extends GetxController {
  // Reactive variable: setiap perubahan .value otomatis memberi tahu Obx.
  final RxInt count = 0.obs;

  void increment() {
    count.value++;
    // Kelipatan 10 (10, 20, 30, ...) -> tampilkan snackbar.
    if (count.value % 10 == 0) {
      CounterFeedback.showMilestone(count.value);
    }
  }

  void decrement() {
    if (count.value > 0) count.value--;
  }

  /// Tampilkan dialog konfirmasi dulu; nilai baru direset kalau user setuju.
  void reset() {
    CounterFeedback.confirmReset(() => count.value = 0);
  }
}