import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/app_theme_config.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  int _selectedCategoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    // ✅ Localized Categories List
    final List<String> categories = [
      'cat_general',
      'cat_account',
      'cat_service',
      'cat_app',
      'cat_payment',
    ];

    // ✅ Localized FAQ Data
    final List<Map<String, String>> faqItems = [
      {'question': 'faq_q1'.tr, 'answer': 'faq_a1'.tr},
      {'question': 'faq_q2'.tr, 'answer': 'faq_a2'.tr},
      {'question': 'faq_q3'.tr, 'answer': 'faq_a3'.tr},
      {'question': 'faq_q4'.tr, 'answer': 'faq_a4'.tr},
      {'question': 'faq_q5'.tr, 'answer': 'faq_a5'.tr},
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Theme.of(context).iconTheme.color,
              size: 28,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'help_center_title'.tr, // ✅ Localized
            style: TextStyle(
              color: Theme.of(context).textTheme.titleMedium?.color,
              fontSize: 22,
              fontWeight: FontWeight.w600,
              height: 1.3, // Typography fix
            ),
          ),
          actions: [
            Icon(
              Icons.more_horiz,
              color: Theme.of(context).iconTheme.color,
              size: 28,
            ),
            const SizedBox(width: 16),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  TabBar(
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.blue,
                    unselectedLabelColor: Colors.grey,
                    labelStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                    indicator: const UnderlineTabIndicator(
                      borderSide: BorderSide(color: Colors.blue, width: 4),
                    ),
                    tabs: [
                      Tab(text: 'faq_tab'.tr), // ✅ Localized
                      Tab(text: 'contact_us_tab'.tr), // ✅ Localized
                    ],
                  ),
                  Container(height: 1, color: Colors.grey.shade300),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            // FAQ Tab
            Column(
              children: [
                const SizedBox(height: 15),
                buildCategory(categories),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 20,
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Theme.of(context).searchBackgroundColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.blue.shade200,
                          width: 1.5,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Theme.of(context).searchBackgroundColor,
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 1.5,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 19,
                        horizontal: 20,
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.grey,
                        size: 24,
                      ),
                      hintText: 'search_hint'.tr, // ✅ Localized
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        height: 1.4,
                      ),
                      suffixIcon: IconButton(
                        icon: Image.asset(
                          AssetIcon.filter,
                          width: 18,
                          height: 18,
                          color: Colors.blueAccent,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: faqItems.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Theme.of(context).backgroundCardColor,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ExpansionTile(
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(18)),
                          ),
                          title: Text(
                            faqItems[index]['question']!,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyLarge?.color,
                              height: 1.4,
                            ),
                          ),
                          children: [
                            const Divider(indent: 16, endIndent: 16),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                              child: Text(
                                faqItems[index]['answer']!,
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.color,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            // Contact Us Tab
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 23),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildContactUs(
                      'cust_service'.tr,
                      AssetIcon.customerSupport,
                      () {
                        Navigator.pushNamed(context, AppRoutes.customerSevice);
                      },
                    ),
                    const SizedBox(height: 20),
                    _buildContactUs('whatsapp'.tr, AssetIcon.whatsapp, () {}),
                    const SizedBox(height: 20),
                    _buildContactUs('website'.tr, AssetIcon.website, () {}),
                    const SizedBox(height: 20),
                    _buildContactUs('facebook'.tr, AssetIcon.facebook, () {}),
                    const SizedBox(height: 20),
                    _buildContactUs('twitter'.tr, AssetIcon.twitter, () {}),
                    const SizedBox(height: 20),
                    _buildContactUs('instagram'.tr, AssetIcon.instagram, () {}),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactUs(String title, String icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: Theme.of(context).backgroundCardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Image.asset(icon, width: 27, height: 27),
            const SizedBox(width: 18),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCategory(List<String> categories) {
    return SizedBox(
      height: 55,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final isSelected = _selectedCategoryIndex == index;
          return OutlinedButton(
            onPressed: () => setState(() => _selectedCategoryIndex = index),
            style: OutlinedButton.styleFrom(
              backgroundColor: isSelected
                  ? Colors.blue
                  : Theme.of(context).backgroundCardColor,
              side: const BorderSide(color: Colors.blue, width: 2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child: Text(
              categories[index].tr, // ✅ Localized category name
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.blue,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          );
        },
      ),
    );
  }
}
