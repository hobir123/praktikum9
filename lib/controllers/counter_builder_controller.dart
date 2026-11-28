import 'package:get/get.dart';

import '../utils/counter_feedback.dart';

/// Controller versi MANUAL (GetBuilder + update()).
///
/// Perbedaan dengan versi Obx:
/// - Variabel biasa (int), BUKAN .obs, sehingga tidak otomatis dipantau.
/// - UI hanya rebuild kalau kita memanggil update() secara manual.
///   Lupa update() = angka berubah di memori tetapi UI tidak berubah.
/// - Lebih hemat memori karena tidak membuat stream/observable.
class CounterBuilderController extends GetxController {
  int count = 0;

  void increment() {
    count++;
    update(); // wajib manual: memberi tahu GetBuilder untuk rebuild
    if (count % 10 == 0) {
      CounterFeedback.showMilestone(count);
    }
  }

  void decrement() {
    if (count > 0) {
      count--;
      update();
    }
  }

  void reset() {
    CounterFeedback.confirmReset(() {
      count = 0;
      update();
    });
  }
}