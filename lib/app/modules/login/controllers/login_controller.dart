import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  TextEditingController test = TextEditingController();
  final showToast = false.obs;

  void login() {
    if (test.text.isEmpty) {
      showToast.value = true;
      return;
    }

    showToast.value = false;
  }

  // void showErrorToast() {
  //   showToast.value = true;

  //   Future.delayed(const Duration(seconds: 3), () {
  //     showToast.value = false;
  //   });
  // }
}
