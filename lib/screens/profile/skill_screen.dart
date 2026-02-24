import 'package:flutter/material.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Skills',
          style: TextStyle(
            color: Colors.black87,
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
                            return InputChip(
                              label: Text(
                                skill,
                                style: const TextStyle(
                                  color: Colors.blue,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: const BorderSide(
                                  color: Colors.blue,
                                  width: 1.8,
                                ),
                              ),
                              deleteIcon: const Icon(
                                Icons.close,
                                size: 18,
                                color: Colors.blue,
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
    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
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
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey[400], size: 22),
                      const SizedBox(width: 16),
                      Expanded(child: _buildHighlightedText(skill)),
                    ],
                  ),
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
    final query = _controller.text.toLowerCase();
    if (query.isEmpty) {
      return Text(
        skill,
        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
      );
    }

    final lowerSkill = skill.toLowerCase();
    final index = lowerSkill.indexOf(query);

    if (index == -1) {
      return Text(
        skill,
        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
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
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          TextSpan(
            text: match,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: after,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  // ── Generic Text Field ──────────────────────────────────────────────────────
  Widget _buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          focusNode: _focusNode,
          decoration: _inputDecoration(label),
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: controller.text.isNotEmpty
                ? FontWeight.w600
                : FontWeight.normal,
          ),
          onChanged: _onSearchChanged,
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      hintText: "Type here...",
      hintStyle: const TextStyle(
        fontSize: 16,
        color: Colors.grey,
        fontWeight: FontWeight.w400,
      ),
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    );
  }
}
