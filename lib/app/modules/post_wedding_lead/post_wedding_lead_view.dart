import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/app_colors.dart';
import 'post_wedding_lead_controller.dart';

class PostWeddingLeadView extends GetView<PostWeddingLeadController> {
  const PostWeddingLeadView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlush,
      appBar: AppBar(
        title: const Text('Create New Wedding Lead'),
        backgroundColor: AppColors.cardBackground,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SectionTitle(index: 1, title: 'Event Information'),
                const SizedBox(height: 12),
                _EventInformationCard(controller: controller),
                const SizedBox(height: 24),
                _SectionTitle(index: 2, title: 'Event Location'),
                const SizedBox(height: 12),
                _EventLocationCard(controller: controller),
                const SizedBox(height: 24),
                _SectionTitle(index: 3, title: 'Events Planned'),
                const SizedBox(height: 12),
                _EventsPlannedCard(controller: controller),
                const SizedBox(height: 24),
                const _SectionTitle(index: 4, title: 'Required Services'),
                const SizedBox(height: 12),
                _RequiredServicesChips(),
                const SizedBox(height: 24),
                _DescriptionField(controller: controller),
                const SizedBox(height: 24),
                _BottomButtons(controller: controller),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.index, required this.title});

  final int index;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: const BoxDecoration(
            color: AppColors.maroon,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            index.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _EventInformationCard extends StatelessWidget {
  const _EventInformationCard({required this.controller});

  final PostWeddingLeadController controller;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Obx(
              () => Row(
                children: [
                  Expanded(
                    child: _DropdownField(
                      label: 'Event Type *',
                      value: controller.eventType.value.isEmpty
                          ? null
                          : controller.eventType.value,
                      items: const ['Wedding', 'Engagement', 'Reception'],
                      onChanged: (value) {
                        controller.eventType.value = value ?? '';
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _DateField(
                      label: 'Event From Date *',
                      selectedDate: controller.fromDate.value,
                      onSelect: (date) => controller.fromDate.value = date,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _DateField(
                      label: 'To Date *',
                      selectedDate: controller.toDate.value,
                      onSelect: (date) => controller.toDate.value = date,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _TextField(
                    label: 'Expected Guest Count *',
                    controller: controller.expectedGuestsController,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _TextField(
                    label: 'Budget *',
                    controller: controller.budgetController,
                    keyboardType: TextInputType.number,
                    prefixText: '₹ ',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EventLocationCard extends StatelessWidget {
  const _EventLocationCard({required this.controller});

  final PostWeddingLeadController controller;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _DropdownField(
                    label: 'State *',
                    value: controller.state.value.isEmpty
                        ? null
                        : controller.state.value,
                    items: const ['Telangana', 'Karnataka', 'Tamil Nadu'],
                    onChanged: (value) => controller.state.value = value ?? '',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _DropdownField(
                    label: 'City *',
                    value: controller.city.value.isEmpty
                        ? null
                        : controller.city.value,
                    items: const ['Hyderabad', 'Bengaluru', 'Chennai'],
                    onChanged: (value) => controller.city.value = value ?? '',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _TextField(
                    label: 'Pincode *',
                    controller: controller.pincodeController,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _TextField(
              label: 'Area / Locality',
              controller: controller.areaController,
            ),
            const SizedBox(height: 16),
            _TextField(
              label: 'Full Address',
              controller: controller.addressController,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}

class _EventsPlannedCard extends StatelessWidget {
  const _EventsPlannedCard({required this.controller});

  final PostWeddingLeadController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < controller.events.length; i++) ...[
                _SingleEventRow(index: i, controller: controller),
                if (i != controller.events.length - 1)
                  const Divider(height: 24),
              ],
              const SizedBox(height: 16),
              TextButton.icon(
                onPressed: controller.addEmptyEvent,
                icon: const Icon(Icons.add, color: AppColors.maroon),
                label: const Text(
                  'Add Event',
                  style: TextStyle(
                    color: AppColors.maroon,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SingleEventRow extends StatelessWidget {
  const _SingleEventRow({required this.index, required this.controller});

  final int index;
  final PostWeddingLeadController controller;

  @override
  Widget build(BuildContext context) {
    final event = controller.events[index];
    final date = event['date'] as DateTime;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _TextField(
            label: 'Event Name',
            initialValue: event['name']?.toString() ?? '',
            onChanged: (value) => event['name'] = value,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 3,
          child: _DateField(
            label: 'Event Date',
            selectedDate: date,
            onSelect: (selected) => event['date'] = selected,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: _TextField(
            label: 'Guests',
            initialValue: event['guests']?.toString() ?? '',
            keyboardType: TextInputType.number,
            onChanged: (value) =>
                event['guests'] = int.tryParse(value) ?? event['guests'] ?? 0,
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: () => controller.removeEvent(index),
          icon: const Icon(
            Icons.close,
            size: 20,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _RequiredServicesChips extends GetView<PostWeddingLeadController> {
  const _RequiredServicesChips();

  @override
  Widget build(BuildContext context) {
    const services = [
      {'id': 1, 'label': 'Decoration'},
      {'id': 2, 'label': 'Catering'},
      {'id': 3, 'label': 'DJ'},
      {'id': 4, 'label': 'Photo and Videographer'},
      {'id': 5, 'label': 'Makeup Artist'},
      {'id': 6, 'label': 'Mehendi Artist'},
      {'id': 7, 'label': 'Priests'},
      {'id': 8, 'label': 'Venue'},
      {'id': 9, 'label': 'Wedding Wear'},
    ];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(
          () => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: services.map((service) {
              final id = service['id'] as int;
              final label = service['label'] as String;
              final isSelected = controller.selectedServiceIds.contains(id);
              return ChoiceChip(
                label: Text(label),
                selected: isSelected,
                onSelected: (_) => controller.toggleService(id),
                selectedColor: AppColors.maroon.withOpacity(0.12),
                labelStyle: TextStyle(
                  color: isSelected ? AppColors.maroon : AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
                shape: StadiumBorder(
                  side: BorderSide(
                    color: isSelected
                        ? AppColors.maroon
                        : AppColors.textSecondary,
                  ),
                ),
                backgroundColor: Colors.white,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class _DescriptionField extends StatelessWidget {
  const _DescriptionField({required this.controller});

  final PostWeddingLeadController controller;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 180,
          child: TextField(
            controller: controller.descriptionController,
            maxLines: null,
            expands: true,
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: 'Enter Description',
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomButtons extends StatelessWidget {
  const _BottomButtons({required this.controller});

  final PostWeddingLeadController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Obx(
          () => OutlinedButton(
            onPressed: controller.isSavingDraft.value
                ? null
                : controller.saveDraft,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              side: const BorderSide(color: AppColors.maroon),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: controller.isSavingDraft.value
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.maroon,
                      ),
                    ),
                  )
                : const Text(
                    'Save as Draft',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.maroon,
                    ),
                  ),
          ),
        ),
        const SizedBox(width: 12),
        Obx(
          () => ElevatedButton(
            onPressed: controller.isPublishing.value
                ? null
                : controller.publishLead,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.maroon,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: controller.isPublishing.value
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Text(
                    'Publish Lead',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
          ),
        ),
      ],
    );
  }
}

class _TextField extends StatelessWidget {
  const _TextField({
    required this.label,
    this.controller,
    this.keyboardType,
    this.prefixText,
    this.maxLines = 1,
    this.initialValue,
    this.onChanged,
  });

  final String label;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? prefixText;
  final int maxLines;
  final String? initialValue;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final field = TextFormField(
      controller: controller,
      initialValue: controller == null ? initialValue : null,
      keyboardType: keyboardType,
      maxLines: maxLines,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        prefixText: prefixText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );

    return field;
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.items,
    required this.onChanged,
    this.value,
  });

  final String label;
  final List<String> items;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      items: items
          .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.selectedDate,
    required this.onSelect,
  });

  final String label;
  final DateTime? selectedDate;
  final ValueChanged<DateTime?> onSelect;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final now = DateTime.now();
        final picked = await showDatePicker(
          context: context,
          initialDate: selectedDate ?? now,
          firstDate: now.subtract(const Duration(days: 365)),
          lastDate: now.add(const Duration(days: 365 * 3)),
        );
        if (picked != null) {
          onSelect(picked);
        }
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          suffixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
        ),
        child: Text(
          selectedDate == null
              ? 'Select date'
              : '${selectedDate!.day.toString().padLeft(2, '0')}/${selectedDate!.month.toString().padLeft(2, '0')}/${selectedDate!.year}',
          style: TextStyle(
            color: selectedDate == null
                ? AppColors.textSecondary
                : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
