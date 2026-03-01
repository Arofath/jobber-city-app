class ContactModel {
  final String type;
  final String value;

  ContactModel({required this.type, required this.value});

  factory ContactModel.fromMap(Map<String, dynamic> map) {
    return ContactModel(type: map['type'] ?? '', value: map['value'] ?? '');
  }
}

class JobModel {
  final int id;
  final String jobTitle;
  final String companyName;
  final String logoUrl;
  final String location;
  final double salaryMin;
  final double salaryMax;
  final String salaryPeriod;
  final String timeType; // Full Time, Part Time, etc.
  final String workMode; // Remote, On-site
  final String category;
  final bool isSaved;

  // --- Fields បន្ថែមសម្រាប់ Job Details ---
  final int vacancy;
  final String website;
  final String jobLevel;
  final String experience;
  final String education;
  final String postedAt;
  final List<String> jobDescription;
  final List<String> minimumQualifications;
  final List<String> perksAndBenefits;
  final List<String> requiredSkills;
  final String aboutCompany;

  final String? workingHours; // សម្រាប់បង្ហាញទូទៅ (ឧទាហរណ៍: 8:00 AM - 5:00 PM)
  final String? workingDays;
  // បន្ថែមលក្ខខណ្ឌពិសេសសម្រាប់ថ្ងៃសៅរ៍ ឬថ្ងៃផ្សេងៗ
  final Map<String, String>? specificSchedule;
  // Ex: {"Saturday": "8:00 AM - 12:00 PM", "Holiday": "Closed"}
  // ផ្នែកទំនាក់ទំនង (Contact)
  final List<ContactModel>? contacts;

  JobModel({
    required this.id,
    required this.jobTitle,
    required this.companyName,
    required this.logoUrl,
    required this.location,
    required this.salaryMin,
    required this.salaryMax,
    required this.salaryPeriod,
    required this.timeType,
    required this.workMode,
    required this.category,
    required this.isSaved,
    required this.vacancy,
    required this.website,
    required this.jobLevel,
    required this.experience,
    required this.education,
    required this.postedAt,
    required this.jobDescription,
    required this.minimumQualifications,
    required this.perksAndBenefits,
    required this.requiredSkills,
    required this.aboutCompany,
    required this.workingHours,
    required this.workingDays,
    this.specificSchedule,
    required this.contacts,
  });

  factory JobModel.fromMap(Map<String, dynamic> map) {
    return JobModel(
      id: map['id'] ?? 0,
      jobTitle: map['jobTitle'] ?? '',
      companyName: map['company'] ?? '',
      logoUrl: map['logo'] ?? '',
      location: map['location'] ?? '',
      salaryMin: (map['salaryMin'] ?? 0).toDouble(),
      salaryMax: (map['salaryMax'] ?? 0).toDouble(),
      salaryPeriod: map['salaryPeriod'] ?? 'per month',
      timeType: map['timeType'] ?? '',
      workMode: map['workMode'] ?? '',
      // បន្ថែមការឆែកទាំងអក្សរតូចធំ ដើម្បីកុំឱ្យចេញតែ 'General'
      category: (map['category'] ?? map['Category'] ?? 'General').toString(),
      isSaved: map['isSaved'] ?? false,
      vacancy: map['vacancy'] ?? 0,
      website: map['website'] ?? '',
      jobLevel: map['jobLevel'] ?? '',
      experience: map['experience'] ?? '',
      education: map['education'] ?? '',
      postedAt: map['postedAt'] ?? '',

      jobDescription: (map['jobDescription'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
      minimumQualifications: (map['minimumQualifications'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
      perksAndBenefits: (map['perksAndBenefits'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
      requiredSkills: (map['requiredSkills'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),

      aboutCompany: map['about'] ?? '',
      workingHours: map['workingHours'], // ទុកឱ្យ null បើគ្មានទិន្នន័យ
      workingDays: map['workingDays'], // ទុកឱ្យ null បើគ្មានទិន្នន័យ

      specificSchedule:
          map['specificSchedule'] is List &&
              (map['specificSchedule'] as List).isNotEmpty
          ? {
              for (var item in (map['specificSchedule'] as List))
                if (item is Map)
                  item['day']?.toString() ?? 'Special':
                      item['hours']?.toString() ?? '',
            }
          : null,

      contacts: (map['contacts'] as List? ?? [])
          .map((x) => ContactModel.fromMap(x is Map<String, dynamic> ? x : {}))
          .toList(),
    );
  }
}
