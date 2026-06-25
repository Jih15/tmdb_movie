import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/services/auth_service.dart';
import 'package:tmdb_movie/app/routes/app_pages.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isEmailError = false.obs;
  final isPasswordError = false.obs;

  final isPasswordVisible = false.obs;

  final showToast = false.obs;
  final toastMessage = ''.obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    emailController.addListener(() {
      if (isEmailError.value) isEmailError.value = false;
    });
    passwordController.addListener(() {
      if (isPasswordError.value) isPasswordError.value = false;
    });
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  void _showToastWithMessage(String message) {
    toastMessage.value = message;
    showToast.value = true;

    Future.delayed(const Duration(seconds: 3), () {
      if (!isClosed) showToast.value = false;
    });
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    isEmailError.value = false;
    isPasswordError.value = false;

    if (email.isEmpty) {
      isEmailError.value = true;
      _showToastWithMessage('Email tidak boleh kosong');
      return;
    }

    if (!_isValidEmail(email)) {
      isEmailError.value = true;
      _showToastWithMessage('Format email tidak valid');
      return;
    }

    if (password.isEmpty) {
      isPasswordError.value = true;
      _showToastWithMessage('Password tidak boleh kosong');
      return;
    }

    if (password.length < 6) {
      isPasswordError.value = true;
      _showToastWithMessage('Password minimal 6 karakter');
      return;
    }

    showToast.value = false;
    isLoading.value = true;

    try {
      final error = await AuthService.to.login(email, password);

      if (error != null) {
        isEmailError.value = true;
        isPasswordError.value = true;
        _showToastWithMessage(error);
        return;
      }

      Get.offNamed(Routes.MAIN);
    } catch (e) {
      isEmailError.value = true;
      isPasswordError.value = true;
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
