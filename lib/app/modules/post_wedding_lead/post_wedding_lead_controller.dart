import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../services/api_client.dart';
import '../../theme/app_colors.dart';

class PostWeddingLeadController extends GetxController {
  PostWeddingLeadController(this._apiClient);

  final ApiClient _apiClient;
  final eventType = ''.obs;
  final fromDate = Rxn<DateTime>();
  final toDate = Rxn<DateTime>();
  final expectedGuestsController = TextEditingController();
  final budgetController = TextEditingController();

  final state = ''.obs;
  final city = ''.obs;
  final pincodeController = TextEditingController();
  final areaController = TextEditingController();
  final addressController = TextEditingController();

  final events = <Map<String, dynamic>>[].obs;

  final descriptionController = TextEditingController();

  final isSavingDraft = false.obs;
  final isPublishing = false.obs;

  final selectedServiceIds = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    events.add({
      'name': 'Haldi',
      'date': DateTime.now(),
      'guests': 100,
    });
  }

  void addEmptyEvent() {
    events.add({
      'name': '',
      'date': DateTime.now(),
      'guests': 0,
    });
  }

  void removeEvent(int index) {
    if (events.length == 1) return;
    events.removeAt(index);
  }

  void toggleService(int id) {
    if (selectedServiceIds.contains(id)) {
      selectedServiceIds.remove(id);
    } else {
      selectedServiceIds.add(id);
    }
  }

  Future<void> saveDraft() async {
    isSavingDraft.value = true;
    await Future<void>.delayed(const Duration(seconds: 1));
    isSavingDraft.value = false;
    Get.snackbar('Draft saved', 'Wedding lead saved as draft.');
  }

  Future<void> publishLead() async {
    final guests =
        int.tryParse(expectedGuestsController.text.trim()) ?? 0;
    final budget = int.tryParse(
          budgetController.text.replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0;

    String? _formatDate(DateTime? date) {
      if (date == null) return null;
      final y = date.year.toString().padLeft(4, '0');
      final m = date.month.toString().padLeft(2, '0');
      final d = date.day.toString().padLeft(2, '0');
      return '$y-$m-$d';
    }

    final body = <String, dynamic>{
      'event_type': eventType.value.isEmpty ? 'Wedding' : eventType.value,
      'from_date': _formatDate(fromDate.value),
      'to_date': _formatDate(toDate.value),
      'expected_guests': guests,
      'budget_min': budget,
      'budget_max': budget,
      'state': state.value,
      'city': city.value,
      'area': areaController.text.trim(),
      'pincode': pincodeController.text.trim(),
      'full_address': addressController.text.trim(),
      'events': events
          .map(
            (e) => {
              'event_name': (e['name'] ?? '').toString(),
              'event_date': _formatDate(e['date'] as DateTime?),
              'guests': e['guests'] ?? 0,
            },
          )
          .toList(),
      'services': selectedServiceIds.toList(),
    };

    isPublishing.value = true;
    try {
      final response = await _apiClient.createWeddingLead(body);
      isPublishing.value = false;

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar(
          'Lead published',
          'Wedding lead published successfully.',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          backgroundColor: AppColors.cardBackground,
          colorText: AppColors.textPrimary,
        );
      } else {
        Get.snackbar(
          'Error',
          'Failed to publish lead. Code: ${response.statusCode ?? 'unknown'}.',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          backgroundColor: AppColors.cardBackground,
          colorText: AppColors.error,
        );
      }
    } catch (e) {
      isPublishing.value = false;
      Get.snackbar(
        'Error',
        'Failed to publish lead. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        backgroundColor: AppColors.cardBackground,
        colorText: AppColors.error,
      );
    }
  }

  @override
  void onClose() {
    expectedGuestsController.dispose();
    budgetController.dispose();
    pincodeController.dispose();
    areaController.dispose();
    addressController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}

