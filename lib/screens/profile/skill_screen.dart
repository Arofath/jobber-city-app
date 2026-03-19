import 'package:flutter/material.dart';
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

  // List of added skills
  final List<String> _skills = [];

  // Filtered skills for search results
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Skills cleared')));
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

    // If no exact match found, allow adding as custom skill
    final exactMatch = _allSkills.any(
      (skill) => skill.toLowerCase() == lowerQuery,
    );
    if (!exactMatch && query.length > 2) {
      matches.insert(0, query); // Add custom search term as option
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
          'Skills',
          style: TextStyle(
            color: SkillThemeHelper.getTitleColor(isDark),
            fontSize: 20,
            fontWeight: FontWeight.w600,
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
                    _buildTextField('Skill', _controller),
                    const SizedBox(height: 8),

                    // Search results dropdown
                    if (_showSearchResults) _buildSearchResults(),

                    // Main input + chips area
                    if (_skills.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: _skills.map((skill) {
                            final isDark =
                                Theme.of(context).brightness == Brightness.dark;
                            return InputChip(
                              label: Text(
                                skill,
                                style: TextStyle(
                                  color: SkillThemeHelper.getChipTextColor(
                                    isDark,
                                  ),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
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
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            );
                          }).toList(),
                        ),
                      ),
                    ],

                    const SizedBox(height: 32),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: SkillThemeHelper.getAccentColor(),
          foregroundColor: Colors.white,
          shadowColor: SkillThemeHelper.getAccentColor().withValues(alpha: 0.3),
          elevation: 8,
        ),
        onPressed: () {},
        child: const Text(
          "Save",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // ── Search Results List ───────────────────────────────────────────────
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
          children: [
            // List of skills
            ..._filteredSkills.map((skill) {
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
            }),
          ],
        ),
      ),
    );
  }

  // Highlight matching text in bold
  Widget _buildHighlightedText(String skill) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final query = _controller.text.toLowerCase();
    if (query.isEmpty) {
      return Text(
        skill,
        style: TextStyle(
          fontSize: 16,
          color: SkillThemeHelper.getBodyText(isDark),
        ),
      );
    }

    final lowerSkill = skill.toLowerCase();
    final index = lowerSkill.indexOf(query);

    if (index == -1) {
      return Text(
        skill,
        style: TextStyle(
          fontSize: 16,
          color: SkillThemeHelper.getBodyText(isDark),
        ),
      );
    }

    final before = skill.substring(0, index);
    final match = skill.substring(index, index + query.length);
    final after = skill.substring(index + query.length);

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: before,
            style: TextStyle(
              fontSize: 16,
              color: SkillThemeHelper.getBodyText(isDark),
            ),
          ),
          TextSpan(
            text: match,
            style: TextStyle(
              fontSize: 16,
              color: SkillThemeHelper.getAccentColor(),
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: after,
            style: TextStyle(
              fontSize: 16,
              color: SkillThemeHelper.getBodyText(isDark),
            ),
          ),
        ],
      ),
    );
  }

  // ── Generic Text Field ──────────────────────────────────────────────────────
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
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: SkillThemeHelper.getCardBg(isDark),
            hintText: 'Enter $label',
            hintStyle: TextStyle(
              color: SkillThemeHelper.getHintColor(isDark),
              fontWeight: FontWeight.w400,
              fontSize: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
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
