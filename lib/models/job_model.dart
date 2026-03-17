import 'dart:convert';

class ContactModel {
  final String type;
  final String value;

  ContactModel({required this.type, required this.value});

  factory ContactModel.fromMap(Map<String, dynamic> map) {
    return ContactModel(type: map['type'] ?? '', value: map['value'] ?? '');
  }

  Map<String, dynamic> toMap() {
    return {'type': type, 'value': value};
  }
}

class JobModel {
  final int id;
  final String user_id;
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
    required this.user_id,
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
    // ១. Helper សម្រាប់បម្លែងទិន្នន័យទៅជា List<String> យ៉ាងសុវត្ថិភាព
    List<String> parseList(dynamic value) {
      if (value == null) return [];
      if (value is List) return value.map((e) => e.toString()).toList();
      if (value is String) {
        try {
          final decoded = jsonDecode(value);
          if (decoded is List) return decoded.map((e) => e.toString()).toList();
        } catch (_) {}
      }
      return [];
    }

    // ២. Helper សម្រាប់ Contacts
    List<ContactModel> parseContacts(dynamic value) {
      if (value == null) return [];
      List dynamicList = [];
      if (value is List) {
        dynamicList = value;
      } else if (value is String) {
        try {
          final decoded = jsonDecode(value);
          if (decoded is List) dynamicList = decoded;
        } catch (_) {}
      }
      return dynamicList.map((x) {
        return ContactModel.fromMap(x is Map<String, dynamic> ? x : {});
      }).toList();
    }

    // ៣. Helper សម្រាប់ Schedule
    Map<String, String>? parseSchedule(dynamic value) {
      if (value == null) return null;

      // បើជា String (ចេញពី SQLite) ត្រូវ Decode សិន
      dynamic dataToProcess = value;
      if (value is String) {
        try {
          dataToProcess = jsonDecode(value);
        } catch (_) {
          return null;
        }
      }

      // ប្រសិនបើកាលពីមុនវាជា List នៃ Map (ឧ. [{"day": "Sat", "hours": "8am"}])
      if (dataToProcess is List) {
        Map<String, String> scheduleMap = {};
        for (var item in dataToProcess) {
          if (item is Map) {
            scheduleMap[item['day']?.toString() ?? 'Special'] =
                item['hours']?.toString() ?? '';
          }
        }
        return scheduleMap.isNotEmpty ? scheduleMap : null;
      }

      // ប្រសិនបើវាជា Map ស្រាប់
      if (dataToProcess is Map) {
        return Map<String, String>.from(dataToProcess);
      }

      return null;
    }

    return JobModel(
      id: map['id'] ?? 0,
      user_id: map['user_id'] ?? '',
      jobTitle: map['jobTitle'] ?? '',
      // ឆែកទាំង ២ ឈ្មោះដើម្បីឱ្យត្រូវទាំង SQLite និង Mock Data
      companyName: map['company'] ?? map['companyName'] ?? '',
      logoUrl: map['logo'] ?? map['logoUrl'] ?? '',
      location: map['location'] ?? '',
      salaryMin: (map['salaryMin'] ?? 0).toDouble(),
      salaryMax: (map['salaryMax'] ?? 0).toDouble(),
      salaryPeriod: map['salaryPeriod'] ?? 'per month',
      timeType: map['timeType'] ?? '',
      workMode: map['workMode'] ?? '',
      category: (map['category'] ?? map['Category'] ?? 'General').toString(),
      isSaved: map['isSaved'] == 1 || map['isSaved'] == true,
      vacancy: map['vacancy'] ?? 0,
      website: map['website'] ?? '',
      jobLevel: map['jobLevel'] ?? '',
      experience: map['experience'] ?? '',
      education: map['education'] ?? '',
      postedAt: map['postedAt'] ?? '',
      aboutCompany: map['about'] ?? map['aboutCompany'] ?? '',
      workingHours: map['workingHours'],
      workingDays: map['workingDays'],

      // ប្រើប្រាស់ Helpers ដើម្បីទាញយកទិន្នន័យ (Lists និង Maps)
      jobDescription: parseList(map['jobDescription']),
      minimumQualifications: parseList(map['minimumQualifications']),
      perksAndBenefits: parseList(map['perksAndBenefits']),
      requiredSkills: parseList(map['requiredSkills']),
      specificSchedule: parseSchedule(map['specificSchedule']),
      contacts: parseContacts(map['contacts']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      // មិនបាច់ដាក់ id ទេបើចង់ឲ្យ SQLite បង្កើត Auto Increment
      'user_id': user_id,
      'jobTitle': jobTitle,
      'companyName': companyName,
      'logoUrl': logoUrl,
      'location': location,
      'salaryMin': salaryMin,
      'salaryMax': salaryMax,
      'salaryPeriod': salaryPeriod,
      'timeType': timeType,
      'workMode': workMode,
      'category': category,
      'isSaved': isSaved
          ? 1
          : 0, // SQLite អត់ស្គាល់ Boolean ទេ ត្រូវប្រើ 1 និង 0
      'vacancy': vacancy,
      'website': website,
      'jobLevel': jobLevel,
      'experience': experience,
      'education': education,
      'postedAt': postedAt,
      'aboutCompany': aboutCompany,
      'workingHours': workingHours,
      'workingDays': workingDays,

      // បម្លែង List និង Map ទៅជា JSON String
      'jobDescription': jsonEncode(jobDescription),
      'minimumQualifications': jsonEncode(minimumQualifications),
      'perksAndBenefits': jsonEncode(perksAndBenefits),
      'requiredSkills': jsonEncode(requiredSkills),
      'specificSchedule': specificSchedule != null
          ? jsonEncode(specificSchedule)
          : null,
      'contacts': contacts != null
          ? jsonEncode(contacts!.map((x) => x.toMap()).toList())
          : null,
    };
  }
}
