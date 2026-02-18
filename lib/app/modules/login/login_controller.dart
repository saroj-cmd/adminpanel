import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/api_client.dart';
import '../../theme/app_colors.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  LoginController(this._apiClient);

  final ApiClient _apiClient;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isPasswordVisible = false.obs;
  final isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  void onForgotPasswordTap() {
    Get.snackbar(
      'Forgot password',
      'Password reset flow is not implemented in this demo.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      backgroundColor: AppColors.cardBackground,
      colorText: AppColors.textPrimary,
    );
  }

  Future<void> login() async {
    final phone = emailController.text.trim();
    final password = passwordController.text;

    if (phone.isEmpty) {
      _showError('Please enter your phone number.');
      return;
    }

    if (password.isEmpty) {
      _showError('Password cannot be empty.');
      return;
    }

    isLoading.value = true;
    try {
      final response = await _apiClient.verifyPassword({
        'phone': phone,
        'password': password,
      });

      isLoading.value = false;

      if (response.statusCode == 200) {
        final data = response.data;
        String? token;
        String? message;

        if (data is Map<String, dynamic>) {
          final innerData = data['data'];
          if (innerData is Map<String, dynamic>) {
            final tokenValue = innerData['token'];
            if (tokenValue is String) {
              token = tokenValue;
            }
            final messageValue = innerData['message'];
            if (messageValue is String) {
              message = messageValue;
            }
          }
        }

        if (token == null || token.isEmpty) {
          _showError('Login succeeded but token was missing.');
          return;
        }

        {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('auth_token', token);
        }

        Get.snackbar(
          'Login',
          message ?? 'Login done',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          backgroundColor: AppColors.cardBackground,
          colorText: AppColors.textPrimary,
        );

        Get.offAllNamed(Routes.home);
      } else {
        _showError(
          'Login failed. Code: ${response.statusCode ?? 'unknown'}.',
        );
      }
    } catch (e) {
      isLoading.value = false;
      _showError('Login failed. Please try again.');
    }
  }

  void _showError(String message) {
    Get.snackbar(
      'Validation error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      backgroundColor: AppColors.cardBackground,
      colorText: AppColors.error,
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

