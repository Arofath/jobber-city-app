import 'package:flutter/material.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/utils/theme/app_theme_config.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  int _selectedCategoryIndex = 0; // Track selected category index

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      'General',
      'Account',
      'Service',
      'Application',
      'Payment',
    ];

    // final List<Map<String, dynamic>> contactUs = [
    //   {'Title': 'Customer Service', 'Icon': AssetIcon.customerSupport},
    //   {'Title': 'WhatsApp', 'Icon': AssetIcon.whatsapp},
    //   {'Title': 'Website', 'Icon': AssetIcon.website},
    //   {'Title': 'Facebook', 'Icon': AssetIcon.facebook},
    //   {'Title': 'Twitter', 'Icon': AssetIcon.twitter},
    //   {'Title': 'Instagram', 'Icon': AssetIcon.instagram},
    // ];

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
            'Help Center',
            style: TextStyle(
              color: Theme.of(context).textTheme.titleMedium?.color,
              fontSize: 23,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            Icon(
              Icons.more_horiz,
              color: Theme.of(context).iconTheme.color,
              size: 28,
            ),
            SizedBox(width: 16),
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
                    ),
                    indicator: const UnderlineTabIndicator(
                      borderSide: BorderSide(color: Colors.blue, width: 4),
                    ),
                    tabs: const [
                      Tab(text: 'FAQ'),
                      Tab(text: 'Contact us'),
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
                        borderSide: BorderSide(color: Colors.blue, width: 1.5),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 19,
                        horizontal: 20,
                      ),
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 20, right: 12),
                        child: Icon(Icons.search, color: Colors.grey, size: 24),
                      ),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),
                      hintText: 'Search',
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: IconButton(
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
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: 5, // 5 FAQ items as shown in image
                    itemBuilder: (context, index) {
                      final faqItems = [
                        {
                          'question': 'What is Jobee?',
                          'answer':
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        },
                        {
                          'question': 'How to apply a job?',
                          'answer':
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        },
                        {
                          'question': 'How do I complete my profile?',
                          'answer':
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        },
                        {
                          'question': 'How do I can delete my account?',
                          'answer':
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        },
                        {
                          'question': 'How do I exit the app?',
                          'answer':
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                        },
                      ];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Theme.of(context).backgroundCardColor,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 5,
                              offset: Offset(
                                0,
                                3,
                              ), // changes position of shadow
                            ),
                          ],
                        ),
                        child: ExpansionTile(
                          backgroundColor: Theme.of(
                            context,
                          ).backgroundCardColor,
                          collapsedBackgroundColor: Theme.of(
                            context,
                          ).backgroundCardColor,

                          tilePadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),

                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(18)),
                            side: BorderSide.none,
                          ),
                          collapsedShape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(18)),
                            side: BorderSide.none,
                          ),

                          title: Text(
                            faqItems[index]['question']!,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyLarge?.color,
                            ),
                          ),

                          iconColor: Colors.blue,
                          collapsedIconColor: Colors.blue,

                          children: [
                            // 🔥 CENTER DIVIDER LINE
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Divider(
                                thickness: 1,
                                color: Colors.grey.withOpacity(0.3),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                              child: Text(
                                faqItems[index]['answer']!,
                                style: TextStyle(
                                  color: Theme.of(context).textColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,

                                  height: 1.4,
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
              child: Column(
                spacing: 20,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.customerSevice);
                    },
                    child: _buildContactUs(
                      'Customer Service',
                      AssetIcon.customerSupport,
                    ),
                  ),
                  _buildContactUs('WhatsApp', AssetIcon.whatsapp),
                  _buildContactUs('Website', AssetIcon.website),
                  _buildContactUs('Facebook', AssetIcon.facebook),
                  _buildContactUs('Twitter', AssetIcon.twitter),
                  _buildContactUs('Instagram', AssetIcon.instagram),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactUs(String title, String icon) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: Theme.of(context).backgroundCardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(icon, width: 27, height: 27),
          SizedBox(width: 18),
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
          ),
        ],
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
            onPressed: () {
              setState(() {
                _selectedCategoryIndex = index;
              });
            },
            style: OutlinedButton.styleFrom(
              backgroundColor: isSelected
                  ? Colors.blue
                  : Theme.of(context).backgroundCardColor,
              side: BorderSide(
                color: isSelected ? Colors.blue : Colors.blue,
                width: 2.2,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              minimumSize: const Size(110, 40),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              categories[index],
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.blue,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        },
      ),
    );
  }
}
