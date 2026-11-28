import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Helper bersama untuk snackbar & dialog, dipakai oleh kedua controller
/// agar tidak ada kode yang terduplikasi. Semua dipanggil TANPA BuildContext.
class CounterFeedback {
  CounterFeedback._();

  /// Snackbar ucapan selamat saat counter kelipatan 10.
  static void showMilestone(int value) {
    Get.snackbar(
      'Selamat! 🎉',
      'Counter sudah mencapai $value!',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 2),
    );
  }

  /// Dialog konfirmasi reset. [onConfirm] hanya jalan jika user menekan "Ya".
  static void confirmReset(VoidCallback onConfirm) {
    Get.defaultDialog(
      title: 'Konfirmasi',
      middleText: 'Yakin reset?',
      textConfirm: 'Ya',
      textCancel: 'Batal',
      confirmTextColor: Colors.white,
      buttonColor: Colors.indigo,
      onConfirm: () {
        onConfirm();
        Get.back(); // tutup dialog
      },
      // onCancel otomatis menutup dialog
      onCancel: () {},
    );
  }
}