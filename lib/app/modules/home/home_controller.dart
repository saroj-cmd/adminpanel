import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/vendor_model.dart';
import '../../services/api_client.dart';
import '../../theme/app_colors.dart';

class HomeController extends GetxController {
  HomeController(this._apiClient);

  final ApiClient _apiClient;

  final vendors = <VendorModel>[].obs;
  final isLoading = false.obs;
  final approvingVendorIds = <int>{}.obs;
  final passwordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getAllVendors();
  }

  Future<void> getAllVendors() async {
    isLoading.value = true;
    try {
      final response = await _apiClient.getAllVendors();

      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          final vendorsData = data['data'];
          if (vendorsData is List) {
            vendors.value = vendorsData
                .map(
                  (item) => VendorModel.fromJson(item as Map<String, dynamic>),
                )
                .toList();
          }
        }
      } else {
        _showError(
          'Failed to load vendors. Code: ${response.statusCode ?? 'unknown'}.',
        );
      }
    } catch (e) {
      _showError('Failed to load vendors. Please try again.');
    } finally {
      isLoading.value = false;
    }
  }

  void openApproveDialog(int vendorId) {
    passwordController.clear();
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Approve Vendor',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Please enter your password to confirm approval.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Enter Password',
                  filled: true,
                  fillColor: AppColors.fieldBackground,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.maroon,
                      width: 1.2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        passwordController.clear();
                        Get.back();
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.maroon),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: AppColors.maroon,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Obx(
                      () {
                        final isApprovingVendor = approvingVendorIds.contains(vendorId);
                        return ElevatedButton(
                          onPressed: isApprovingVendor
                              ? null
                              : () => approveVendor(vendorId),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.maroon,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: isApprovingVendor
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : const Text(
                                  'Approve',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> approveVendor(int vendorId) async {
    final password = passwordController.text.trim();

    if (password.isEmpty) {
      _showError('Please enter your password.');
      return;
    }

    approvingVendorIds.add(vendorId);
    try {
      final response = await _apiClient.approveVendor(vendorId, password);

      if (response.statusCode == 200) {
        passwordController.clear();
        Get.back();
        Get.snackbar(
          'Success',
          'Vendor approved successfully.',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          backgroundColor: AppColors.cardBackground,
          colorText: AppColors.textPrimary,
        );
        await getAllVendors();
      } else {
        _showError(
          'Failed to approve vendor. Code: ${response.statusCode ?? 'unknown'}.',
        );
      }
    } catch (e) {
      _showError('Failed to approve vendor. Please try again.');
    } finally {
      approvingVendorIds.remove(vendorId);
    }
  }

  void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      backgroundColor: AppColors.cardBackground,
      colorText: AppColors.error,
    );
  }

  bool isApproving(int vendorId) => approvingVendorIds.contains(vendorId);

  @override
  void onClose() {
    passwordController.dispose();
    super.onClose();
  }
}
