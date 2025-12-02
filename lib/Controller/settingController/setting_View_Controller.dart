import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingViewController extends GetxController {
  var isOn = false.obs;
  var selectedPourTime = '5 sec'.obs;
  final List<String> pourOptions = ['5 sec', '10 sec', '15 sec', '20 sec', '25 sec', '30 sec', '35 sec', '40 sec'];

  late TextEditingController usernameController;
  late TextEditingController vatController;

  @override
  void onInit() {
    super.onInit();
    usernameController = TextEditingController(text: 'Theme');
    vatController = TextEditingController();
  }

  @override
  void onClose() {
    usernameController.dispose();
    vatController.dispose();
    super.onClose();
  }

  void toggleSwitch() {
    isOn.value = !isOn.value;
  }

  void updatePourTime(String newValue) {
    selectedPourTime.value = newValue;
  }
}
