class JobModel {
  final int id;
  final String jobTitle;
  final String companyName;
  final String logoUrl;
  final String location;
  final double salaryMin;
  final double salaryMax;
  final String salaryPeriod;
  final String jobType; // Full Time, Part Time, etc.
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

  JobModel({
    required this.id,
    required this.jobTitle,
    required this.companyName,
    required this.logoUrl,
    required this.location,
    required this.salaryMin,
    required this.salaryMax,
    required this.salaryPeriod,
    required this.jobType,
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
      jobType: map['timeType'] ?? '',
      workMode: map['workMode'] ?? '',
      category: map['category'] ?? "General",
      isSaved: map['isSaved'] ?? false,

      // Map ទិន្នន័យថ្មី
      vacancy: map['vacancy'] ?? 0,
      website: map['website'] ?? '',
      jobLevel: map['jobLevel'] ?? '',
      experience: map['experience'] ?? '',
      education: map['education'] ?? '',
      postedAt: map['postedAt'] ?? '',
      // បំប្លែង List<dynamic> ទៅជា List<String>
      jobDescription: List<String>.from(map['jobDescription'] ?? []),
      minimumQualifications: List<String>.from(
        map['minimumQualifications'] ?? [],
      ),
      perksAndBenefits: List<String>.from(map['perksAndBenefits'] ?? []),
      requiredSkills: List<String>.from(map['requiredSkills'] ?? []),
      aboutCompany: map['about'] ?? '',
    );
  }
}
