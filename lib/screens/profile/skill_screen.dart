import 'package:flutter/material.dart';
import 'package:get/get.dart'; // ✅ Required for .tr
import 'package:jobber_city_app/utils/theme/asset_icon.dart';
import 'package:jobber_city_app/utils/theme/color_screen/skill_theme_helper.dart';

class SkillScreen extends StatefulWidget {
  const SkillScreen({super.key});

  @override
  State<SkillScreen> createState() => _SkillScreenState();
}

class _SkillScreenState extends State<SkillScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  // Comprehensive list of predefined skills
  final List<String> _allSkills = [
    'Communication',
    'Leadership',
    'Problem Solving',
    'Teamwork',
    'Time Management',
    'Critical Thinking',
    'Creativity',
    'Adaptability',
    'Project Management',
    'Data Analysis',
    'Programming',
    'Design',
    'Marketing',
    'Sales',
    'Customer Service',
    'Public Speaking',
    'Writing',
    'Research',
    'Negotiation',
    'Planning',
    'Strategic Thinking',
    'Decision Making',
    'Emotional Intelligence',
    'Conflict Resolution',
    'Mentoring',
    'Coaching',
    'Budgeting',
    'Forecasting',
    'Risk Management',
    'Quality Assurance',
    'Agile Methodology',
    'Scrum',
    'Kanban',
    'Microsoft Office',
    'Excel',
    'PowerPoint',
    'Word',
    'Google Workspace',
    'Python',
    'Java',
    'JavaScript',
    'TypeScript',
    'React',
    'Vue',
    'Angular',
    'Node.js',
    'Flutter',
    'Swift',
    'Kotlin',
    'PHP',
    'Ruby',
    'SQL',
    'MongoDB',
    'PostgreSQL',
    'MySQL',
    'Firebase',
    'AWS',
    'Azure',
    'Docker',
    'Kubernetes',
    'Git',
    'GitHub',
    'GitLab',
    'CI/CD',
    'Photoshop',
    'Illustrator',
    'Figma',
    'Sketch',
    'Adobe XD',
    'InDesign',
    'Premiere Pro',
    'After Effects',
    'Blender',
    'Cinema 4D',
    'SEO',
    'SEM',
    'Content Marketing',
    'Social Media Marketing',
    'Email Marketing',
    'Google Analytics',
    'Facebook Ads',
    'Google Ads',
    'Copywriting',
    'Blogging',
    'Video Editing',
    'Photography',
    'Financial Analysis',
    'Accounting',
    'Bookkeeping',
    'Tax Preparation',
    'Investment Analysis',
    'Business Development',
    'Market Research',
    'CRM',
    'Salesforce',
    'HubSpot',
    'Zendesk',
    'Slack',
    'Trello',
    'Asana',
    'Jira',
    'Confluence',
    'Notion',
    'Monday.com',
    'Machine Learning',
    'Deep Learning',
    'Neural Networks',
    'TensorFlow',
    'PyTorch',
    'NLP',
    'Computer Vision',
    'Data Mining',
    'Statistics',
    'R Programming',
    'MATLAB',
    'Tableau',
    'Power BI',
    'Looker',
    'Network Security',
    'Cybersecurity',
    'Penetration Testing',
    'Ethical Hacking',
    'Cloud Security',
    'Compliance',
    'GDPR',
    'Contract Management',
    'Procurement',
    'Supply Chain Management',
    'Logistics',
    'Inventory Management',
    'Six Sigma',
    'Lean Manufacturing',
    'AutoCAD',
    'SolidWorks',
    'MATLAB',
    'Simulink',
    'ANSYS',
    'Medical Coding',
    'Patient Care',
    'Clinical Research',
    'Pharmaceutical',
    'Legal Research',
    'Contract Law',
    'Intellectual Property',
    'Litigation',
    'Teaching',
    'Curriculum Development',
    'E-learning',
    'Instructional Design',
  ];

  final List<String> _skills = [];
  List<String> _filteredSkills = [];
  bool _showSearchResults = false;

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _removeSkill(String skill) {
    setState(() {
      _skills.remove(skill);
    });
  }

  void _addSkill(String skill) {
    if (!_skills.contains(skill)) {
      setState(() {
        _skills.add(skill);
        _controller.clear();
        _filteredSkills = [];
        _showSearchResults = false;
      });
    }
  }

  void _clearAllData() {
    if (_skills.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('skills_cleared'.tr)), // ✅ Localized
      );
      setState(() {
        _skills.clear();
      });
    }
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredSkills = [];
        _showSearchResults = false;
      });
      return;
    }

    final lowerQuery = query.toLowerCase();
    final matches = _allSkills
        .where(
          (skill) =>
              skill.toLowerCase().contains(lowerQuery) &&
              !_skills.contains(skill),
        )
        .take(8)
        .toList();

    final exactMatch = _allSkills.any(
      (skill) => skill.toLowerCase() == lowerQuery,
    );
    if (!exactMatch && query.length > 2) {
      matches.insert(0, query);
    }

    setState(() {
      _filteredSkills = matches;
      _showSearchResults = matches.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: SkillThemeHelper.getScaffoldBg(isDark),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SkillThemeHelper.getScaffoldBg(isDark),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: SkillThemeHelper.getTitleColor(isDark),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'skills_title'.tr, // ✅ Localized
          style: TextStyle(
            color: SkillThemeHelper.getTitleColor(isDark),
            fontSize: 20,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: _clearAllData,
            child: Image.asset(AssetIcon.delete, height: 27),
          ),
          const SizedBox(width: 15),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextField(
                      'skill_label'.tr,
                      _controller,
                    ), // ✅ Localized
                    const SizedBox(height: 8),
                    if (_showSearchResults) _buildSearchResults(),
                    if (_skills.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: _skills.map((skill) {
                            return InputChip(
                              label: Text(
                                skill,
                                style: TextStyle(
                                  color: SkillThemeHelper.getChipTextColor(
                                    isDark,
                                  ),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  height: 1.4, // ✅ Typography fix
                                ),
                              ),
                              backgroundColor: SkillThemeHelper.getCardBg(
                                isDark,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: SkillThemeHelper.getChipBorderColor(
                                    isDark,
                                  ),
                                  width: 1.8,
                                ),
                              ),
                              deleteIcon: Icon(
                                Icons.close,
                                size: 18,
                                color: SkillThemeHelper.getChipDeleteIconColor(
                                  isDark,
                                ),
                              ),
                              onDeleted: () => _removeSkill(skill),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Container(padding: const EdgeInsets.all(20), child: _buildButton()),
          ],
        ),
      ),
    );
  }

  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: SkillThemeHelper.getAccentColor(),
          foregroundColor: Colors.white,
          elevation: 8,
        ),
        onPressed: () {},
        child: Text(
          "save_btn".tr, // ✅ Localized
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            height: 1.4,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 16),
      decoration: BoxDecoration(
        color: SkillThemeHelper.getSearchResultBg(isDark),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _filteredSkills.map((skill) {
            return InkWell(
              onTap: () => _addSkill(skill),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: SkillThemeHelper.getBorderColor(isDark),
                      width: 0.5,
                    ),
                  ),
                ),
                child: _buildHighlightedText(skill),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildHighlightedText(String skill) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final query = _controller.text.toLowerCase();
    final bodyStyle = TextStyle(
      fontSize: 16,
      color: SkillThemeHelper.getBodyText(isDark),
      height: 1.4,
    );

    if (query.isEmpty) return Text(skill, style: bodyStyle);

    final lowerSkill = skill.toLowerCase();
    final index = lowerSkill.indexOf(query);

    if (index == -1) return Text(skill, style: bodyStyle);

    final before = skill.substring(0, index);
    final match = skill.substring(index, index + query.length);
    final after = skill.substring(index + query.length);

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: before, style: bodyStyle),
          TextSpan(
            text: match,
            style: TextStyle(
              fontSize: 16,
              color: SkillThemeHelper.getAccentColor(),
              fontWeight: FontWeight.bold,
              height: 1.4,
            ),
          ),
          TextSpan(text: after, style: bodyStyle),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: SkillThemeHelper.getSubtitleColor(isDark),
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          focusNode: _focusNode,
          cursorColor: SkillThemeHelper.getAccentColor(),
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: SkillThemeHelper.getBodyText(isDark),
            height: 1.4,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: SkillThemeHelper.getCardBg(isDark),
            hintText: 'enter_skill_hint'.tr, // ✅ Localized
            hintStyle: TextStyle(
              color: SkillThemeHelper.getHintColor(isDark),
              fontWeight: FontWeight.w400,
              fontSize: 15,
              height: 1.4,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: SkillThemeHelper.getAccentColor(),
                width: 1.5,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
          onChanged: _onSearchChanged,
        ),
      ],
    );
  }
}
