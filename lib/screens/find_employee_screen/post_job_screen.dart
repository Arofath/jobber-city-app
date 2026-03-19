// lib/screens/employer/post_job_screen.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jobber_city_app/controllers/auth_controller.dart';
import 'package:jobber_city_app/controllers/post_job_controller.dart';
import 'package:jobber_city_app/models/job_model.dart';

import '../../controllers/home_filter_controller.dart';

class PostJobScreen extends StatefulWidget {
  final JobModel? jobToEdit; // បន្ថែម parameter សម្រាប់ Mode កែប្រែ
  const PostJobScreen({super.key, this.jobToEdit});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen>
    with TickerProviderStateMixin {
  // ── Step control ──────────────────────────────────────────
  int _currentStep = 0;
  static const int _totalSteps = 4;

  late AnimationController _stepAnimCtrl;
  late Animation<double> _stepFade;
  late Animation<Offset> _stepSlide;

  // ── Step 1: Basic Info ────────────────────────────────────
  File? _companyLogo;
  final _jobTitleCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  String? _selectedCategory;
  String? _selectedTimeType;
  String? _selectedWorkMode;
  String? _selectedJobLevel;

  // ── Step 2: Compensation ──────────────────────────────────
  final _salaryMinCtrl = TextEditingController();
  final _salaryMaxCtrl = TextEditingController();
  String _salaryPeriod = 'per month';
  final _vacancyCtrl = TextEditingController(text: '1');
  String? _selectedExperience;
  String? _selectedEducation;

  // ── Step 3: Details ───────────────────────────────────────
  final _descCtrl = TextEditingController();
  final _qualCtrl = TextEditingController();
  final _aboutCtrl = TextEditingController();
  final List<String> _perks = [];
  final List<String> _skills = [];
  final _perkCtrl = TextEditingController();
  final _skillCtrl = TextEditingController();
  final _customCategoryCtrl = TextEditingController();

  // ── Step 4: Schedule & Contact ────────────────────────────
  String? _selectedWorkingDays;
  final _workingHoursCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _telegramCtrl = TextEditingController();

  // ── Design tokens ─────────────────────────────────────────

  // ── Dropdown options ──────────────────────────────────────
  static const _categories = [
    'Design', 'Marketing', 'Technology', 'Engineering', 'Customer Service',
    'Accounting', 'HR', 'Operations', 'Education', 'Healthcare',
    'Other (Type your own)', // 🌟 បន្ថែមមួយនេះ
  ];
  static const _timeTypes = [
    'Full Time',
    'Part Time',
    'Contract',
    'Freelance',
    'Internship',
  ];
  static const _workModes = ['Onsite', 'Remote', 'Hybrid'];
  static const _jobLevels = [
    'Internship / OJT',
    'Junior',
    'Mid-level',
    'Senior',
    'Manager',
    'Director',
  ];
  static const _experienceLevels = [
    'No Experience',
    '< 1 Year',
    '1-2 Years',
    '3-5 Years',
    '5+ Years',
  ];
  static const _educationLevels = [
    'High School',
    'Associate Degree',
    "Bachelor's Degree",
    "Master's Degree",
    'PhD',
  ];
  static const _salaryPeriods = [
    'per month',
    'per year',
    'per hour',
    'per project',
  ];
  static const _workingDaysOptions = [
    'Mon - Fri',
    'Mon - Sat',
    'Sat - Sun',
    'Flexible',
  ];

  // ── Time Picker Helper ───────────────────────────────────
  Future<void> _pickWorkingHours(BuildContext context) async {
    // ១. ជ្រើសរើសម៉ោងចូលធ្វើការ (Start Time)
    final TimeOfDay? startTime = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 8, minute: 0),
      helpText: 'Select Start Time',
    );

    if (startTime != null) {
      // ២. ជ្រើសរើសម៉ោងចេញពីធ្វើការ (End Time)
      final TimeOfDay? endTime = await showTimePicker(
        context: context,
        initialTime: const TimeOfDay(hour: 17, minute: 0), // ម៉ោង 5 ល្ងាច
        helpText: 'Select End Time',
      );

      if (endTime != null && mounted) {
        // ៣. បម្លែងម៉ោងទៅជាអក្សរ (AM/PM) ហើយបញ្ចូលគ្នា
        final localizations = MaterialLocalizations.of(context);
        final formattedStart = localizations.formatTimeOfDay(startTime);
        final formattedEnd = localizations.formatTimeOfDay(endTime);

        setState(() {
          // ឧទាហរណ៍លទ្ធផល: "8:00 AM - 5:00 PM"
          _workingHoursCtrl.text = '$formattedStart - $formattedEnd';
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _stepAnimCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    )..forward();
    _stepFade = CurvedAnimation(parent: _stepAnimCtrl, curve: Curves.easeOut);
    _stepSlide = Tween<Offset>(
      begin: const Offset(0.06, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _stepAnimCtrl, curve: Curves.easeOut));

    // 🌟 ១. ទាញយក Profile របស់ថៅកែពី AuthController
    final profile = Get.find<AuthController>().profileData.value;

    // 🌟 ២. ពិនិត្យមើលថាតើគាត់កំពុង Edit Job ចាស់ ឬ Post Job ថ្មី
    if (widget.jobToEdit != null) {
      // ករណី Edit Job៖ ទាញទិន្នន័យពីការងារចាស់មកបង្ហាញ
      final job = widget.jobToEdit!;

      if (job.logoUrl.isNotEmpty) _companyLogo = File(job.logoUrl);
      _jobTitleCtrl.text = job.jobTitle;
      _locationCtrl.text = job.location;
      _selectedCategory = job.category;
      _selectedTimeType = job.timeType;
      _selectedWorkMode = job.workMode;
      _selectedJobLevel = job.jobLevel;

      _salaryMinCtrl.text = job.salaryMin.toInt().toString();
      _salaryMaxCtrl.text = job.salaryMax.toInt().toString();
      _salaryPeriod = job.salaryPeriod;
      _vacancyCtrl.text = job.vacancy.toString();
      _selectedExperience = job.experience;
      _selectedEducation = job.education;

      _descCtrl.text = job.jobDescription.join('\n');
      _qualCtrl.text = job.minimumQualifications.join('\n');

      _aboutCtrl.text = job.aboutCompany; // ទាញ About ពី Job ចាស់
      _perks.addAll(job.perksAndBenefits);
      _skills.addAll(job.requiredSkills);
      _selectedWorkingDays = job.workingDays;
      _workingHoursCtrl.text = job.workingHours ?? '';

      if (job.contacts != null) {
        for (var contact in job.contacts!) {
          if (contact.type == 'Email') _emailCtrl.text = contact.value;
          if (contact.type == 'Telegram') _telegramCtrl.text = contact.value;
        }
      }
    } else {
      // 🌟 ករណី Post Job ថ្មី៖ ធ្វើការ Auto-fill ទិន្នន័យពី Profile
      if (profile != null) {
        // Auto-fill Logo
        if (profile.photoUrl != null && profile.photoUrl!.isNotEmpty) {
          _companyLogo = File(profile.photoUrl!);
        }

        // Auto-fill About Company
        if (profile.aboutCompany != null && profile.aboutCompany!.isNotEmpty) {
          _aboutCtrl.text = profile.aboutCompany!;
        } else if (profile.position != null) {
          // បើអត់មាន about យក position មកដាក់សិន
          _aboutCtrl.text = profile.position!;
        }

        // Auto-fill Contact Info (Email & Telegram)
        if (profile.email != null) {
          _emailCtrl.text = profile.email!;
        }
        if (profile.telegram != null) {
          _telegramCtrl.text = profile.telegram!;
        }
      }
    }
  }

  @override
  void dispose() {
    _stepAnimCtrl.dispose();
    for (final c in [
      _jobTitleCtrl,
      _locationCtrl,
      _salaryMinCtrl,
      _salaryMaxCtrl,
      _vacancyCtrl,
      _descCtrl,
      _qualCtrl,
      _aboutCtrl,
      _perkCtrl,
      _skillCtrl,
      _workingHoursCtrl,
      _emailCtrl,
      _telegramCtrl,
      _customCategoryCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
      _stepAnimCtrl.reset();
      _stepAnimCtrl.forward();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _stepAnimCtrl.reset();
      _stepAnimCtrl.forward();
    }
  }

  // ត្រូវប្រាកដថាអ្នកដាក់ពាក្យ async នៅទីនេះ
  Future<void> _submitJob() async {
    final PostJobController jobCtrl = Get.find<PostJobController>();
    final currentUserId = Get.find<AuthController>().authData.value?.id ?? '';

    // ១. Validation
    if (_jobTitleCtrl.text.trim().isEmpty ||
        _locationCtrl.text.trim().isEmpty ||
        _selectedCategory == null ||
        _selectedJobLevel == null) {
      Get.snackbar(
        "Missing Information",
        "Please fill in all required fields (*)",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    // ២. រៀបចំទិន្នន័យ
    List<String> descList = _descCtrl.text
        .split('\n')
        .where((e) => e.trim().isNotEmpty)
        .toList();
    List<String> qualList = _qualCtrl.text
        .split('\n')
        .where((e) => e.trim().isNotEmpty)
        .toList();

    // 🌟 កំណត់ Category ចុងក្រោយ
    String finalCategory = _selectedCategory ?? 'Other';
    if (_selectedCategory == 'Other (Type your own)') {
      finalCategory = _customCategoryCtrl.text.trim();
      // បើគាត់រើស Other តែអត់វាយអក្សរ យើងដាក់ General ឱ្យ
      if (finalCategory.isEmpty) finalCategory = 'General';
    }

    JobModel newJob = JobModel(

      id: widget.jobToEdit?.id ?? 0,
      user_id: currentUserId,
      jobTitle: _jobTitleCtrl.text,
      companyName: 'My Company',
      logoUrl: _companyLogo?.path ?? '',
      location: _locationCtrl.text,
      salaryMin: double.tryParse(_salaryMinCtrl.text) ?? 0.0,
      salaryMax: double.tryParse(_salaryMaxCtrl.text) ?? 0.0,
      salaryPeriod: _salaryPeriod,
      timeType: _selectedTimeType ?? 'Full Time',
      workMode: _selectedWorkMode ?? 'Onsite',
      category: _selectedCategory ?? 'Other',
      isSaved: false,
      vacancy: int.tryParse(_vacancyCtrl.text) ?? 1,
      website: '',
      jobLevel: _selectedJobLevel ?? '',
      experience: _selectedExperience ?? '',
      education: _selectedEducation ?? '',
      postedAt: DateTime.now().toIso8601String(),
      aboutCompany: _aboutCtrl.text,
      jobDescription: descList,
      minimumQualifications: qualList,
      perksAndBenefits: _perks,
      requiredSkills: _skills,
      workingDays: _selectedWorkingDays,
      workingHours: _workingHoursCtrl.text,
      specificSchedule: null,
      contacts: [
        if (_emailCtrl.text.isNotEmpty)
          ContactModel(type: 'Email', value: _emailCtrl.text),
        if (_telegramCtrl.text.isNotEmpty)
          ContactModel(type: 'Telegram', value: _telegramCtrl.text),
      ],
    );

    // ៣. បញ្ជូនទិន្នន័យ និងរង់ចាំលទ្ធផល (ត្រូវមានពាក្យ await 🌟)
    bool isSuccess;
    if (widget.jobToEdit == null) {
      isSuccess = await jobCtrl.postJob(newJob);
    } else {
      isSuccess = await jobCtrl.updateJob(newJob);
    }
    // ៤. ឆែកលទ្ធផល
    if (isSuccess) {
      Get.back(); // បិទទំព័រ Post Job

      // 🌟 ១. ប្រាប់ HomeFilterController ឱ្យទាញទិន្នន័យថ្មីពី Database មកវិញភ្លាមៗ 🌟
      if (Get.isRegistered<HomeFilterController>()) {
        Get.find<HomeFilterController>().fetchAllJobs();
      }

      // 🌟 ២. (បើមាន) ប្រាប់ PostJobController ឱ្យ Refresh បញ្ជីការងាររបស់ថៅកែ (My Jobs)
      // ដើម្បីឱ្យទំព័រ Profile របស់គាត់ឃើញការងារទី ៤ នេះដែរ
      // Get.find<PostJobController>().fetchMyPostedJobs(អាយឌីថៅកែ);

      Get.snackbar(
        "Success",
        "Job posted successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    } else {
      Get.snackbar(
        "Failed", 
        "Something went wrong. Please try again.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  // ── Image picker helper ───────────────────────────────────
  Future<void> _pickLogo() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (picked != null) setState(() => _companyLogo = File(picked.path));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _StepIndicator(current: _currentStep, total: _totalSteps),
          Expanded(
            child: FadeTransition(
              opacity: _stepFade,
              child: SlideTransition(
                position: _stepSlide,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                  child: _buildCurrentStep(),
                ),
              ),
            ),
          ),
          _StepNavBar(
            currentStep: _currentStep,
            totalSteps: _totalSteps,
            onBack: _prevStep,
            onNext: _nextStep,
            onSubmit: _submitJob,
            isEditMode: widget.jobToEdit != null,
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _Step1BasicInfo(
          companyLogo: _companyLogo,
          onPickLogo: _pickLogo,
          onRemoveLogo: () => setState(() => _companyLogo = null),
          jobTitleCtrl: _jobTitleCtrl,
          locationCtrl: _locationCtrl,
          customCategoryCtrl: _customCategoryCtrl,
          selectedCategory: _selectedCategory,
          selectedTimeType: _selectedTimeType,
          selectedWorkMode: _selectedWorkMode,
          selectedJobLevel: _selectedJobLevel,
          categories: _categories,
          timeTypes: _timeTypes,
          workModes: _workModes,
          jobLevels: _jobLevels,
          onCategoryChanged: (v) => setState(() => _selectedCategory = v),
          onTimeTypeChanged: (v) => setState(() => _selectedTimeType = v),
          onWorkModeChanged: (v) => setState(() => _selectedWorkMode = v),
          onJobLevelChanged: (v) => setState(() => _selectedJobLevel = v),
        );
      case 1:
        return _Step2Compensation(
          salaryMinCtrl: _salaryMinCtrl,
          salaryMaxCtrl: _salaryMaxCtrl,
          salaryPeriod: _salaryPeriod,
          vacancyCtrl: _vacancyCtrl,
          selectedExperience: _selectedExperience,
          selectedEducation: _selectedEducation,
          salaryPeriods: _salaryPeriods,
          experienceLevels: _experienceLevels,
          educationLevels: _educationLevels,
          onSalaryPeriodChanged: (v) => setState(() => _salaryPeriod = v!),
          onExperienceChanged: (v) => setState(() => _selectedExperience = v),
          onEducationChanged: (v) => setState(() => _selectedEducation = v),
        );
      case 2:
        return _Step3Details(
          descCtrl: _descCtrl,
          qualCtrl: _qualCtrl,
          aboutCtrl: _aboutCtrl,
          perks: _perks,
          skills: _skills,
          perkCtrl: _perkCtrl,
          skillCtrl: _skillCtrl,
          onAddPerk: (v) {
            if (v.trim().isNotEmpty) {
              setState(() {
                _perks.add(v.trim());
                _perkCtrl.clear();
              });
            }
          },
          onRemovePerk: (i) => setState(() => _perks.removeAt(i)),
          onAddSkill: (v) {
            if (v.trim().isNotEmpty) {
              setState(() {
                _skills.add(v.trim());
                _skillCtrl.clear();
              });
            }
          },
          onRemoveSkill: (i) => setState(() => _skills.removeAt(i)),
        );
      case 3:
        return _Step4Schedule(
          selectedWorkingDays: _selectedWorkingDays,
          workingHoursCtrl: _workingHoursCtrl,
          emailCtrl: _emailCtrl,
          telegramCtrl: _telegramCtrl,
          workingDaysOptions: _workingDaysOptions,
          onWorkingDaysChanged: (v) => setState(() => _selectedWorkingDays = v),
          onPickWorkingHours: () => _pickWorkingHours(context),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 16,
          color: Color(0xFF0F0F0F),
        ),
      ),
      title: Text(
        widget.jobToEdit != null ? 'Edit Job' : 'Post a Job',
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: Color(0xFF0F0F0F),
          letterSpacing: -0.2,
        ),
      ),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: const Color(0xFFF0F0F0)),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// STEP INDICATOR
// ══════════════════════════════════════════════════════════════
class _StepIndicator extends StatelessWidget {
  final int current;
  final int total;

  static const _stepLabels = ['Basic Info', 'Salary', 'Details', 'Schedule'];
  static const _stepIcons = [
    Icons.work_outline_rounded,
    Icons.attach_money_rounded,
    Icons.description_outlined,
    Icons.schedule_rounded,
  ];

  const _StepIndicator({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Row(
        children: List.generate(total * 2 - 1, (i) {
          if (i.isOdd) {
            final filled = (i ~/ 2) < current;
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 2,
                decoration: BoxDecoration(
                  color: filled
                      ? const Color(0xFF2E5BFF)
                      : const Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            );
          }
          final idx = i ~/ 2;
          return _StepDot(
            icon: _stepIcons[idx],
            label: _stepLabels[idx],
            isDone: idx < current,
            isActive: idx == current,
          );
        }),
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDone;
  final bool isActive;

  const _StepDot({
    required this.icon,
    required this.label,
    required this.isDone,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: isActive ? 42 : 36,
          height: isActive ? 42 : 36,
          decoration: BoxDecoration(
            color: isDone || isActive
                ? const Color(0xFF2E5BFF)
                : const Color(0xFFF0F0F0),
            shape: BoxShape.circle,
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: const Color(0xFF2E5BFF).withOpacity(0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Icon(
            isDone ? Icons.check_rounded : icon,
            size: isActive ? 20 : 17,
            color: isDone || isActive ? Colors.white : const Color(0xFFBBBBBB),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
            color: isActive
                ? const Color(0xFF2E5BFF)
                : isDone
                ? const Color(0xFF0F0F0F)
                : const Color(0xFFAAAAAA),
          ),
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════
// STEP 1 — BASIC INFO  (with Company Logo)
// ══════════════════════════════════════════════════════════════
class _Step1BasicInfo extends StatelessWidget {
  final File? companyLogo;
  final VoidCallback onPickLogo;
  final VoidCallback onRemoveLogo;

  final TextEditingController jobTitleCtrl;
  final TextEditingController locationCtrl;
  final TextEditingController customCategoryCtrl;
  final String? selectedCategory;
  final String? selectedTimeType;
  final String? selectedWorkMode;
  final String? selectedJobLevel;
  final List<String> categories;
  final List<String> timeTypes;
  final List<String> workModes;
  final List<String> jobLevels;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String?> onTimeTypeChanged;
  final ValueChanged<String?> onWorkModeChanged;
  final ValueChanged<String?> onJobLevelChanged;

  const _Step1BasicInfo({
    required this.companyLogo,
    required this.onPickLogo,
    required this.onRemoveLogo,
    required this.jobTitleCtrl,
    required this.locationCtrl,
    required this.customCategoryCtrl,
    required this.selectedCategory,
    required this.selectedTimeType,
    required this.selectedWorkMode,
    required this.selectedJobLevel,
    required this.categories,
    required this.timeTypes,
    required this.workModes,
    required this.jobLevels,
    required this.onCategoryChanged,
    required this.onTimeTypeChanged,
    required this.onWorkModeChanged,
    required this.onJobLevelChanged,
  });

  IconData _timeTypeIcon(String t) {
    switch (t) {
      case 'Full Time':
        return Icons.schedule_rounded;
      case 'Part Time':
        return Icons.timelapse_rounded;
      case 'Contract':
        return Icons.assignment_outlined;
      case 'Freelance':
        return Icons.laptop_outlined;
      default:
        return Icons.school_outlined;
    }
  }

  IconData _workModeIcon(String m) {
    switch (m) {
      case 'Remote':
        return Icons.home_work_outlined;
      case 'On-site':
        return Icons.business_outlined;
      default:
        return Icons.sync_alt_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepHeader(
          title: 'Basic Information',
          subtitle: 'Tell candidates what this position is about',
          icon: Icons.work_outline_rounded,
        ),
        const SizedBox(height: 24),

        // ── Company Logo ─────────────────────────────────
        _CompanyLogoCard(
          logo: companyLogo,
          onPick: onPickLogo,
          onRemove: onRemoveLogo,
        ),
        const SizedBox(height: 16),

        // ── Job Info Card ────────────────────────────────
        _FormCard(
          children: [
            _FormField(
              label: 'Job Title',
              required: true,
              child: _TextInput(
                controller: jobTitleCtrl,
                hint: 'e.g. Community Officer',
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Location',
              required: true,
              child: _TextInput(
                controller: locationCtrl,
                hint: 'e.g. Khan Chamkarmon, Phnom Penh',
                icon: Icons.location_on_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _FormCard(
          children: [
            _FormField(
              label: 'Category',
              required: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _DropField(
                    hint: 'Select category',
                    value: selectedCategory,
                    items: categories,
                    onChanged: onCategoryChanged,
                  ),
                  // 🌟 លោតប្រអប់វាយអក្សរ បើគាត់រើសយក "Other"
                  if (selectedCategory == 'Other (Type your own)') ...[
                    const SizedBox(height: 10),
                    _TextInput(
                      controller:
                          customCategoryCtrl, // កុំភ្លេច pass controller នេះពី PostJobScreen មកផង
                      hint: 'e.g. Construction, Real Estate...',
                      icon: Icons.edit_note_rounded,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Job Level',
              required: true,
              child: _DropField(
                hint: 'Select level',
                value: selectedJobLevel,
                items: jobLevels,
                onChanged: onJobLevelChanged,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _FormCard(
          children: [
            _FormField(
              label: 'Employment Type',
              required: true,
              child: _ChipSelector(
                options: timeTypes.map((t) => (t, _timeTypeIcon(t))).toList(),
                selected: selectedTimeType,
                onTap: onTimeTypeChanged,
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Work Mode',
              required: true,
              child: _ChipSelector(
                options: workModes.map((m) => (m, _workModeIcon(m))).toList(),
                selected: selectedWorkMode,
                onTap: onWorkModeChanged,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════
// COMPANY LOGO CARD
// ══════════════════════════════════════════════════════════════
class _CompanyLogoCard extends StatelessWidget {
  final File? logo;
  final VoidCallback onPick;
  final VoidCallback onRemove;

  const _CompanyLogoCard({
    required this.logo,
    required this.onPick,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.055),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // ── Logo tap area ──────────────────────────────
          GestureDetector(
            onTap: onPick,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: logo != null
                        ? Colors.transparent
                        : const Color(0xFFF0F3FF),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: logo != null
                          ? const Color(0xFF2E5BFF).withOpacity(0.30)
                          : const Color(0xFF2E5BFF).withOpacity(0.15),
                      width: 1.5,
                    ),
                    boxShadow: logo != null
                        ? [
                            BoxShadow(
                              color: const Color(0xFF2E5BFF).withOpacity(0.15),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : [],
                    image: logo != null
                        ? DecorationImage(
                            image: FileImage(logo!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: logo == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.add_photo_alternate_rounded,
                              size: 28,
                              color: Color(0xFF2E5BFF),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Upload',
                              style: TextStyle(
                                fontSize: 9.5,
                                color: Color(0xFF2E5BFF),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        )
                      : null,
                ),

                // Required star badge
                Positioned(
                  top: -5,
                  right: -5,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE53935),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        '*',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
                ),

                // Remove button when image selected
                if (logo != null)
                  Positioned(
                    bottom: -5,
                    right: -5,
                    child: GestureDetector(
                      onTap: onRemove,
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDC2626),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(
                          Icons.close_rounded,
                          size: 11,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // ── Text + actions ────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Text(
                      'Company Logo',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F0F0F),
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      '*',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFFE53935),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  logo != null
                      ? 'Logo selected ✓'
                      : 'Tap the box to upload your company logo',
                  style: TextStyle(
                    fontSize: 12,
                    color: logo != null
                        ? const Color(0xFF16A34A)
                        : const Color(0xFF8A8A8A),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    // Upload / Change button
                    GestureDetector(
                      onTap: onPick,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
                          ),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF2E5BFF).withOpacity(0.28),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              logo != null
                                  ? Icons.edit_rounded
                                  : Icons.upload_rounded,
                              size: 13,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              logo != null ? 'Change' : 'Upload',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Remove button
                    if (logo != null) ...[
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: onRemove,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDC2626).withOpacity(0.08),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFFDC2626).withOpacity(0.20),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.delete_outline_rounded,
                                size: 13,
                                color: Color(0xFFDC2626),
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Remove',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFDC2626),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// STEP 2 — COMPENSATION  (unchanged)
// ══════════════════════════════════════════════════════════════
class _Step2Compensation extends StatelessWidget {
  final TextEditingController salaryMinCtrl;
  final TextEditingController salaryMaxCtrl;
  final String salaryPeriod;
  final TextEditingController vacancyCtrl;
  final String? selectedExperience;
  final String? selectedEducation;
  final List<String> salaryPeriods;
  final List<String> experienceLevels;
  final List<String> educationLevels;
  final ValueChanged<String?> onSalaryPeriodChanged;
  final ValueChanged<String?> onExperienceChanged;
  final ValueChanged<String?> onEducationChanged;

  const _Step2Compensation({
    required this.salaryMinCtrl,
    required this.salaryMaxCtrl,
    required this.salaryPeriod,
    required this.vacancyCtrl,
    required this.selectedExperience,
    required this.selectedEducation,
    required this.salaryPeriods,
    required this.experienceLevels,
    required this.educationLevels,
    required this.onSalaryPeriodChanged,
    required this.onExperienceChanged,
    required this.onEducationChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepHeader(
          title: 'Compensation & Requirements',
          subtitle: 'Set salary and candidate requirements',
          icon: Icons.attach_money_rounded,
        ),
        const SizedBox(height: 24),
        _FormCard(
          children: [
            _FormField(
              label: 'Salary Range (\$)',
              required: true,
              child: Row(
                children: [
                  Expanded(
                    child: _TextInput(
                      controller: salaryMinCtrl,
                      hint: 'Min',
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      '–',
                      style: TextStyle(fontSize: 18, color: Color(0xFF8A8A8A)),
                    ),
                  ),
                  Expanded(
                    child: _TextInput(
                      controller: salaryMaxCtrl,
                      hint: 'Max',
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Salary Period',
              required: false,
              child: _DropField(
                hint: 'Select period',
                value: salaryPeriod,
                items: salaryPeriods,
                onChanged: onSalaryPeriodChanged,
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Number of Vacancies',
              required: true,
              child: _TextInput(
                controller: vacancyCtrl,
                hint: '1',
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                icon: Icons.people_alt_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _FormCard(
          children: [
            _FormField(
              label: 'Experience Required',
              required: true,
              child: _DropField(
                hint: 'Select experience',
                value: selectedExperience,
                items: experienceLevels,
                onChanged: onExperienceChanged,
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Education Required',
              required: true,
              child: _DropField(
                hint: 'Select education',
                value: selectedEducation,
                items: educationLevels,
                onChanged: onEducationChanged,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════
// STEP 3 — DETAILS  (unchanged)
// ══════════════════════════════════════════════════════════════
class _Step3Details extends StatelessWidget {
  final TextEditingController descCtrl,
      qualCtrl,
      aboutCtrl,
      perkCtrl,
      skillCtrl;
  final List<String> perks, skills;
  final ValueChanged<String> onAddPerk, onAddSkill;
  final ValueChanged<int> onRemovePerk, onRemoveSkill;

  const _Step3Details({
    required this.descCtrl,
    required this.qualCtrl,
    required this.aboutCtrl,
    required this.perks,
    required this.skills,
    required this.perkCtrl,
    required this.skillCtrl,
    required this.onAddPerk,
    required this.onRemovePerk,
    required this.onAddSkill,
    required this.onRemoveSkill,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepHeader(
          title: 'Job Details',
          subtitle: 'Describe the role clearly to attract the right candidates',
          icon: Icons.description_outlined,
        ),
        const SizedBox(height: 24),
        _FormCard(
          children: [
            _FormField(
              label: 'Job Description',
              required: true,
              child: _TextInput(
                controller: descCtrl,
                hint: 'List the main responsibilities, one per line...',
                maxLines: 5,
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Minimum Qualifications',
              required: true,
              child: _TextInput(
                controller: qualCtrl,
                hint: 'List required qualifications, one per line...',
                maxLines: 4,
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'About Company',
              required: false,
              child: _TextInput(
                controller: aboutCtrl,
                hint: 'Brief description of your company...',
                maxLines: 3,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _FormCard(
          children: [
            _FormField(
              label: 'Perks & Benefits',
              required: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _TagInput(
                    controller: perkCtrl,
                    hint: 'Add a benefit (e.g. Remote Work)',
                    onAdd: onAddPerk,
                    icon: Icons.card_giftcard_rounded,
                  ),
                  if (perks.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: List.generate(
                        perks.length,
                        (i) => _RemovableChip(
                          label: perks[i],
                          color: const Color(0xFF16A34A),
                          onRemove: () => onRemovePerk(i),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _FormCard(
          children: [
            _FormField(
              label: 'Required Skills',
              required: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _TagInput(
                    controller: skillCtrl,
                    hint: 'Add a skill (e.g. Flutter)',
                    onAdd: onAddSkill,
                    icon: Icons.psychology_rounded,
                  ),
                  if (skills.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: List.generate(
                        skills.length,
                        (i) => _RemovableChip(
                          label: skills[i],
                          color: const Color(0xFF2E5BFF),
                          onRemove: () => onRemoveSkill(i),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════
// STEP 4 — SCHEDULE & CONTACT  (unchanged)
// ══════════════════════════════════════════════════════════════
class _Step4Schedule extends StatelessWidget {
  final String? selectedWorkingDays;
  final TextEditingController workingHoursCtrl, emailCtrl, telegramCtrl;
  final List<String> workingDaysOptions;
  final ValueChanged<String?> onWorkingDaysChanged;
  final VoidCallback onPickWorkingHours;

  const _Step4Schedule({
    required this.selectedWorkingDays,
    required this.workingHoursCtrl,
    required this.emailCtrl,
    required this.telegramCtrl,
    required this.workingDaysOptions,
    required this.onWorkingDaysChanged,
    required this.onPickWorkingHours,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepHeader(
          title: 'Schedule & Contact',
          subtitle: 'Set working hours and how applicants can reach you',
          icon: Icons.schedule_rounded,
        ),
        const SizedBox(height: 24),
        _FormCard(
          children: [
            _FormField(
              label: 'Working Days',
              required: false,
              child: _DropField(
                hint: 'Select working days',
                value: selectedWorkingDays,
                items: workingDaysOptions,
                onChanged: onWorkingDaysChanged,
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Working Hours',
              required: false,
              child: _TextInput(
                controller: workingHoursCtrl,
                hint: 'e.g. 8:00 AM – 5:00 PM or Flexible Hours (20h/week)',
                icon: Icons.access_time_rounded,
                readOnly: true, // 🌟 បិទមិនឱ្យវាយអក្សរ
                onTap: onPickWorkingHours, // 🌟 ហៅមុខងារពេលចុចលើប្រអប់
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _FormCard(
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 14),
              child: Row(
                children: [
                  Icon(
                    Icons.contact_phone_outlined,
                    size: 16,
                    color: Color(0xFF8A8A8A),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Contact Information',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8A8A8A),
                    ),
                  ),
                ],
              ),
            ),
            _FormField(
              label: 'Email',
              required: false,
              child: _TextInput(
                controller: emailCtrl,
                hint: 'hr@yourcompany.com',
                keyboardType: TextInputType.emailAddress,
                icon: Icons.mail_outline_rounded,
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Telegram',
              required: false,
              child: _TextInput(
                controller: telegramCtrl,
                hint: '@yourhandle',
                icon: Icons.send_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF2E5BFF).withOpacity(0.06),
                const Color(0xFF5B7FFF).withOpacity(0.03),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: const Color(0xFF2E5BFF).withOpacity(0.15),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E5BFF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.info_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Almost done!',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2E5BFF),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'Review your details above, then tap "Post Job" to publish this listing immediately.',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF555555),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════
// NAVIGATION BAR  (unchanged)
// ══════════════════════════════════════════════════════════════
class _StepNavBar extends StatelessWidget {
  final int currentStep, totalSteps;
  final VoidCallback onBack, onNext, onSubmit;
  final bool isEditMode;

  const _StepNavBar({
    required this.currentStep,
    required this.totalSteps,
    required this.onBack,
    required this.onNext,
    required this.onSubmit,
    this.isEditMode = false,
  });

  @override
  Widget build(BuildContext context) {
    final isLast = currentStep == totalSteps - 1;
    final PostJobController jobCtrl = Get.find<PostJobController>();
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        MediaQuery.of(context).padding.bottom + 14,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          if (currentStep > 0)
            GestureDetector(
              onTap: onBack,
              child: Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: Color(0xFF555555),
                ),
              ),
            )
          else
            const SizedBox(width: 52),
          const SizedBox(width: 12),
          Expanded(
            child: Obx(() {
              bool isLoading = jobCtrl.isLoading.value;
              return GestureDetector(
                onTap: isLoading ? null : (isLast ? onSubmit : onNext),
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isLast
                          ? [const Color(0xFF16A34A), const Color(0xFF22C55E)]
                          : [const Color(0xFF2E5BFF), const Color(0xFF5B7FFF)],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color:
                            (isLast
                                    ? const Color(0xFF16A34A)
                                    : const Color(0xFF2E5BFF))
                                .withOpacity(0.35),
                        blurRadius: 14,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: isLoading && isLast
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                isLast
                                    ? (isEditMode ? 'Update Job' : 'Post Job')
                                    : 'Next',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                isLast
                                    ? Icons.check_circle_rounded
                                    : Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ],
                          ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// SHARED FORM WIDGETS  (unchanged)
// ══════════════════════════════════════════════════════════════
class _StepHeader extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  const _StepHeader({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2E5BFF), Color(0xFF5B7FFF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(13),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF2E5BFF).withOpacity(0.30),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F0F0F),
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF8A8A8A),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FormCard extends StatelessWidget {
  final List<Widget> children;
  const _FormCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.055),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  final String label;
  final bool required;
  final Widget child;
  const _FormField({
    required this.label,
    required this.required,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8A8A8A),
                letterSpacing: 0.2,
              ),
            ),
            if (required) ...[
              const SizedBox(width: 3),
              const Text(
                '*',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE53935),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 7),
        child,
      ],
    );
  }
}

class _TextInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final int maxLines;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final IconData? icon;
  final bool readOnly; // 🌟 ១. បន្ថែមអថេរនេះ
  final VoidCallback? onTap; // 🌟 ២. បន្ថែមអថេរនេះ

  const _TextInput({
    required this.controller,
    required this.hint,
    this.maxLines = 1,
    this.keyboardType,
    this.inputFormatters,
    this.icon,
    this.readOnly = false, // 🌟 កំណត់លំនាំដើម
    this.onTap, // 🌟
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      readOnly: readOnly, // 🌟 ៣. បញ្ចូលទៅក្នុង TextField
      onTap: onTap, // 🌟 ៤. បញ្ចូលទៅក្នុង TextField
      style: const TextStyle(
        fontSize: 14,
        color: Color(0xFF0F0F0F),
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          fontSize: 13,
          color: Color(0xFFBBBBBB),
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: icon != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Icon(icon, size: 18, color: const Color(0xFF8A8A8A)),
              )
            : null,
        prefixIconConstraints: const BoxConstraints(minWidth: 44),
        filled: true,
        fillColor: const Color(0xFFF5F5F5),
        contentPadding: EdgeInsets.symmetric(
          horizontal: icon != null ? 4 : 14,
          vertical: 13,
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
          borderSide: const BorderSide(color: Color(0xFF2E5BFF), width: 1.5),
        ),
      ),
    );
  }
}

class _DropField extends StatelessWidget {
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DropField({
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (_) => _PickerSheet(
          title: hint,
          items: items,
          selected: value,
          onSelect: (v) {
            onChanged(v);
            Navigator.pop(context);
          },
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: value != null
                ? const Color(0xFF2E5BFF).withOpacity(0.3)
                : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                value ?? hint,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: value != null ? FontWeight.w500 : FontWeight.w400,
                  color: value != null
                      ? const Color(0xFF0F0F0F)
                      : const Color(0xFFBBBBBB),
                ),
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: Color(0xFF8A8A8A),
            ),
          ],
        ),
      ),
    );
  }
}

class _PickerSheet extends StatelessWidget {
  final String title;
  final List<String> items;
  final String? selected;
  final ValueChanged<String> onSelect;

  const _PickerSheet({
    required this.title,
    required this.items,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 10),
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFDDDDDD),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F0F0F),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) {
                final item = items[i];
                final sel = item == selected;
                return ListTile(
                  dense: true,
                  onTap: () => onSelect(item),
                  title: Text(
                    item,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                      color: sel
                          ? const Color(0xFF2E5BFF)
                          : const Color(0xFF0F0F0F),
                    ),
                  ),
                  trailing: sel
                      ? const Icon(
                          Icons.check_rounded,
                          size: 18,
                          color: Color(0xFF2E5BFF),
                        )
                      : null,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ChipSelector extends StatelessWidget {
  final List<(String, IconData)> options;
  final String? selected;
  final ValueChanged<String?> onTap;

  const _ChipSelector({
    required this.options,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((opt) {
        final (label, icon) = opt;
        final isSelected = selected == label;
        return GestureDetector(
          onTap: () => onTap(isSelected ? null : label),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF2E5BFF)
                  : const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF2E5BFF)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 14,
                  color: isSelected ? Colors.white : const Color(0xFF8A8A8A),
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : const Color(0xFF555555),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _TagInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onAdd;
  final IconData icon;

  const _TagInput({
    required this.controller,
    required this.hint,
    required this.onAdd,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            style: const TextStyle(fontSize: 14, color: Color(0xFF0F0F0F)),
            onSubmitted: onAdd,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                fontSize: 13,
                color: Color(0xFFBBBBBB),
              ),
              prefixIcon: Icon(icon, size: 16, color: const Color(0xFF8A8A8A)),
              filled: true,
              fillColor: const Color(0xFFF5F5F5),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Color(0xFF2E5BFF),
                  width: 1.5,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () => onAdd(controller.text),
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFF2E5BFF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
          ),
        ),
      ],
    );
  }
}

class _RemovableChip extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onRemove;

  const _RemovableChip({
    required this.label,
    required this.color,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onRemove,
            child: Icon(Icons.close_rounded, size: 14, color: color),
          ),
        ],
      ),
    );
  }
}
