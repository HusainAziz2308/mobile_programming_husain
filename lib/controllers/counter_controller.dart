
import 'package:get/get.dart';

class CounterController extends GetxController {

  // ==========================================
  // 1. STATE COUNTER
  // ==========================================

  // Reactive variable untuk versi Obx.
  final reactiveCounter = 0.obs;

  // Variabel biasa untuk versi GetBuilder.
  int builderCounter = 0;


  // ==========================================
  // 2. LOGIKA VERSI OBX
  // ==========================================

  void addObx() {
    reactiveCounter.value++;
    _checkMilestone(reactiveCounter.value);
  }

  void subtractObx() {
    if (reactiveCounter.value <= 0) return;

    reactiveCounter.value--;
  }

  void resetObx() {
    reactiveCounter.value = 0;
  }


  // ==========================================
  // 3. LOGIKA VERSI GETBUILDER
  // ==========================================

  void addGetBuilder() {
    builderCounter++;

    // Memberi tahu GetBuilder agar melakukan rebuild.
    update();

    _checkMilestone(builderCounter);
  }

  void subtractGetBuilder() {
    if (builderCounter <= 0) return;

    builderCounter--;

    update();
  }

  void resetGetBuilder() {
    builderCounter = 0;

    update();
  }


  // ==========================================
  // 4. SNACKBAR KELIPATAN 10
  // ==========================================

  void _checkMilestone(int value) {
    if (value > 0 && value % 10 == 0) {
      Get.snackbar(
        'Selamat! 🎉',
        'Counter berhasil mencapai angka $value!',
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 3),
      );
    }
  }


  // ==========================================
  // 5. KONFIRMASI RESET
  // ==========================================

  void confirmResetObx() {
    _showResetDialog(resetObx);
  }

  void confirmResetGetBuilder() {
    _showResetDialog(resetGetBuilder);
  }

  void _showResetDialog(void Function() resetAction) {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      textConfirm: 'Ya, Reset',
      textCancel: 'Batal',
      onConfirm: () {
        resetAction();

        // Menutup dialog setelah konfirmasi.
        Get.back();
      },
    );
  }
}
