import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/services/auth_service.dart';
import 'package:tmdb_movie/app/routes/app_pages.dart';

class LoginController extends GetxController {
  // TextEditingController test = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final showToast = false.obs;
  final toastMessage = ''.obs;
  final isLoading = false.obs;
  final isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  void _showToastWithMessage(String message) {
    toastMessage.value = message;
    showToast.value = true;

    // FIX #4: Auto-dismiss toast setelah 3 detik
    Future.delayed(const Duration(seconds: 3), () {
      if (!isClosed) showToast.value = false;
    });
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty) {
      _showToastWithMessage('Email tidak boleh kosong');
      return;
    }

    if (!_isValidEmail(email)) {
      _showToastWithMessage('Format email tidak valid');
      return;
    }

    if (password.isEmpty) {
      _showToastWithMessage('Password tidak boleh kosong');
      return;
    }

    if (password.length < 6) {
      _showToastWithMessage('Password minimal 6 karakter');
      return;
    }

    showToast.value = false;
    isLoading.value = true;

    try {
      final error = await AuthService.to.login(email, password);

      if (error != null) {
        _showToastWithMessage(error);
        return;
      }

      Get.offNamed(Routes.HOME);
    } catch (e) {
      _showToastWithMessage('Login gagal, coba lagi');
    } finally {
      if (!isClosed) isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
