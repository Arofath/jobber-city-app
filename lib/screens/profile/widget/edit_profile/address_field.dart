import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/controllers/edit_profile_controller.dart';
import 'package:jobber_city_app/screens/profile/widget/edit_profile/build_field.dart';

import '../../../../data/cambodia_location_data.dart';
import 'build_drop_down.dart';

// ── Nationality Field ─────────────────────────────────────────
// Dark mode is handled by FieldLabel + DropdownTile — no changes here.
class NationalityField extends StatelessWidget {
  const NationalityField({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EditProfileController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel(label: 'Nationality', required: true),
        const SizedBox(height: 6),
        Obx(
          () => DropdownTile(
            hint: 'Select Nationality',
            value: controller.nationality.value.isEmpty
                ? null
                : controller.nationality.value,
            icon: Icons.flag_outlined,
            onTap: () => showPicker(
              context: context,
              title: 'Nationality',
              items: nationalities,
              onSelect: (val) {
                controller.nationality.value = val;
              },
            ),
          ),
        ),
      ],
    );
  }
}

// ── Province Field ────────────────────────────────────────────
class ProvinceField extends StatelessWidget {
  final EditProfileController controller;
  const ProvinceField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel(label: 'City / Province', required: true),
        const SizedBox(height: 6),
        Obx(
          () => DropdownTile(
            hint: 'Select Province',
            value: controller.province.value,
            icon: Icons.location_city_outlined,
            onTap: () => showPicker(
              context: context,
              title: 'City / Province',
              items: controller.provinces,
              onSelect: controller.onProvinceChanged,
            ),
          ),
        ),
      ],
    );
  }
}

// ── District Field ────────────────────────────────────────────
class DistrictField extends StatelessWidget {
  final EditProfileController controller;
  const DistrictField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel(label: 'District / Khan', required: true),
        const SizedBox(height: 6),
        Obx(() {
          final enabled = controller.province.value != null;
          return DropdownTile(
            hint: enabled ? 'Select District' : 'Select province first',
            value: controller.district.value,
            icon: Icons.map_outlined,
            enabled: enabled,
            onTap: enabled
                ? () => showPicker(
                    context: context,
                    title: 'District / Khan',
                    items: controller.districts,
                    onSelect: controller.onDistrictChanged,
                  )
                : null,
          );
        }),
      ],
    );
  }
}

// ── Commune Field ─────────────────────────────────────────────
class CommuneField extends StatelessWidget {
  final EditProfileController controller;
  const CommuneField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel(label: 'Commune / Sangkat', required: true),
        const SizedBox(height: 6),
        Obx(() {
          final enabled = controller.district.value != null;
          return DropdownTile(
            hint: enabled ? 'Select Commune' : 'Select district first',
            value: controller.commune.value,
            icon: Icons.location_on_outlined,
            enabled: enabled,
            onTap: enabled
                ? () => showPicker(
                    context: context,
                    title: 'Commune / Sangkat',
                    items: controller.communes,
                    onSelect: controller.onCommuneChanged,
                  )
                : null,
          );
        }),
      ],
    );
  }
}

// ── Village Field ─────────────────────────────────────────────
class VillageField extends StatelessWidget {
  final EditProfileController controller;
  const VillageField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FieldLabel(label: 'Village'),
        const SizedBox(height: 6),
        Obx(() {
          final enabled =
              controller.commune.value != null &&
              controller.villages.isNotEmpty;
          return DropdownTile(
            hint: controller.commune.value == null
                ? 'Select commune first'
                : controller.villages.isEmpty
                ? 'No villages available'
                : 'Select Village (optional)',
            value: controller.village.value,
            icon: Icons.holiday_village_outlined,
            enabled: enabled,
            onTap: enabled
                ? () => showPicker(
                    context: context,
                    title: 'Village',
                    items: controller.villages,
                    onSelect: (val) => controller.village.value = val,
                  )
                : null,
          );
        }),
      ],
    );
  }
}
