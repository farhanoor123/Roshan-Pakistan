import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/app_data.dart';
import '../routes/app_routes.dart';

class AppController extends GetxController {
  final province = 'Sindh'.obs;
  final city = 'Karachi'.obs;
  final area = 'Gulshan-e-Iqbal'.obs;
  final search = ''.obs;

  final powerOn = false.obs;
  final outageMinutes = 42.obs;
  final filter = 0.obs; // 0 = sab, 1 = light gayi, 2 = light aa gayi

  final reports = <OutageReport>[
    const OutageReport(isOn: false, block: 'Block 13-D', reporter: 'Bilal R.', minutes: 42, confirms: 12),
    const OutageReport(isOn: false, block: 'Block 7', reporter: 'Sana K.', minutes: 39, confirms: 9),
    const OutageReport(isOn: true, block: 'Block 3', reporter: 'Imran A.', minutes: 5, confirms: 21),
    const OutageReport(isOn: false, block: 'Block 3', reporter: 'Hira M.', minutes: 360, confirms: 17),
    const OutageReport(isOn: true, block: 'Block 10-A', reporter: 'Usman T.', minutes: 1440, confirms: 14),
    const OutageReport(isOn: false, block: 'Block 13-D', reporter: 'Zara N.', minutes: 1440, confirms: 8),
  ].obs;

  // Naya report form
  final reportIsOn = true.obs;
  final whenIndex = 0.obs;
  final noteCtrl = TextEditingController();
  static const whenLabels = ['Abhi', '5 min', '15 min', '30 min'];
  static const whenMinutes = [0, 5, 15, 30];

  List<OutageReport> get filtered {
    if (filter.value == 1) return reports.where((r) => !r.isOn).toList();
    if (filter.value == 2) return reports.where((r) => r.isOn).toList();
    return reports.toList();
  }

  void selectCity(String c) {
    city.value = c;
    area.value = kLocations[province.value]![c]!.first;
  }

  void quickReport(bool on) => _add(on, 0);

  void submitReport() {
    _add(reportIsOn.value, whenMinutes[whenIndex.value]);
    noteCtrl.clear();
    whenIndex.value = 0;
    filter.value = 0; // naya report list mein nazar aaye
    Get.offAllNamed(AppRoutes.reports);
    Get.snackbar('Shukriya', 'Aapki report bhej di gayi hai');
  }

  void _add(bool on, int minutes) {
    reports.insert(
      0,
      OutageReport(
        isOn: on,
        block: 'Block 13-D',
        reporter: 'Aap',
        minutes: minutes,
        confirms: 0,
      ),
    );
    powerOn.value = on;
    outageMinutes.value = on ? 0 : minutes;
  }

  @override
  void onClose() {
    noteCtrl.dispose();
    super.onClose();
  }
}