import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobber_city_app/screens/setting/language_screen.dart';

class JobSeekingStatusScreem extends StatefulWidget {
  const JobSeekingStatusScreem({super.key});

  @override
  State<JobSeekingStatusScreem> createState() => _JobSeekingStatusScreemState();
}

class _JobSeekingStatusScreemState extends State<JobSeekingStatusScreem> {
  int _selectedStatus = 0;

  @override
  Widget build(BuildContext context) {
    // GetBuilder rebuilds the screen whenever Get.updateLocale() is called,
    // so all .tr strings switch language immediately.
    return GetBuilder<LanguageController>(
      init: Get.put(LanguageController(), permanent: true),
      builder: (_) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Theme.of(context).iconTheme.color,
                size: 28,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'job_seeking_status'.tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Theme.of(context).textTheme.titleLarge?.color,
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                _buildRadioItem(
                  value: 0,
                  title: 'status_active'.tr,
                  description: 'status_active_desc'.tr,
                ),
                const SizedBox(height: 18),
                _buildDivider(),
                const SizedBox(height: 18),
                _buildRadioItem(
                  value: 1,
                  title: 'status_passive'.tr,
                  description: 'status_passive_desc'.tr,
                ),
                const SizedBox(height: 18),
                _buildDivider(),
                const SizedBox(height: 18),
                _buildRadioItem(
                  value: 2,
                  title: 'status_none'.tr,
                  description: 'status_none_desc'.tr,
                ),
                const Spacer(),
                _buildButton(),
                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(
        color:
            Theme.of(context).dividerTheme.color?.withOpacity(0.2) ??
            Colors.grey.withOpacity(0.2),
        thickness: 1.2,
      ),
    );
  }

  Widget _buildRadioItem({
    required int value,
    required String title,
    required String description,
  }) {
    final bool isSelected = _selectedStatus == value;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        setState(() => _selectedStatus = value);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _customRadio(selected: isSelected),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white70
                          : Colors.black54,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _customRadio({required bool selected}) {
    return Container(
      width: 24,
      height: 24,
      margin: const EdgeInsets.only(top: 2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? Colors.blue : Colors.grey.shade400,
          width: 2,
        ),
      ),
      child: selected
          ? Center(
              child: Container(
                width: 14,
                height: 14,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue,
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shadowColor: Colors.blue.withValues(alpha: 0.3),
          elevation: 8,
        ),
        onPressed: () {
          Get.back();
        },
        child: Text(
          'save'.tr,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
