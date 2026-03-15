// lib/data/company_data.dart

// ── Models ─────────────────────────────────────────────────────

class Applicant {
  final String id;
  final String name;
  final String role;
  final String avatarUrl;
  final String appliedDate;
  final String experience;
  final String education;
  final List<String> skills;
  final String resumeUrl;
  ApplicationStatus status;

  Applicant({
    required this.id,
    required this.name,
    required this.role,
    required this.avatarUrl,
    required this.appliedDate,
    required this.experience,
    required this.education,
    required this.skills,
    required this.resumeUrl,
    this.status = ApplicationStatus.pending,
  });
}

enum ApplicationStatus { pending, accepted, rejected }

class JobPost {
  final int id;
  final String jobTitle;
  final String company;
  final String logo;
  final String location;
  final int salaryMin;
  final int salaryMax;
  final String salaryPeriod;
  final String timeType;
  final String workMode;
  final String category;
  final int vacancy;
  final String website;
  final String jobLevel;
  final String experience;
  final String education;
  final String postedAt;
  final String workingDays;
  final String workingHours;
  final List<Map<String, String>> contacts;
  final List<String> jobDescription;
  final List<String> minimumQualifications;
  final List<String> perksAndBenefits;
  final List<String> requiredSkills;
  final String about;
  bool isActive;
  final List<Applicant> applicants;

  JobPost({
    required this.id,
    required this.jobTitle,
    required this.company,
    required this.logo,
    required this.location,
    required this.salaryMin,
    required this.salaryMax,
    required this.salaryPeriod,
    required this.timeType,
    required this.workMode,
    required this.category,
    required this.vacancy,
    required this.website,
    required this.jobLevel,
    required this.experience,
    required this.education,
    required this.postedAt,
    required this.workingDays,
    required this.workingHours,
    required this.contacts,
    required this.jobDescription,
    required this.minimumQualifications,
    required this.perksAndBenefits,
    required this.requiredSkills,
    required this.about,
    this.isActive = true,
    this.applicants = const [],
  });
}

// ── Sample Data ────────────────────────────────────────────────

final List<Applicant> sampleApplicants = [
  Applicant(
    id: 'a1',
    name: 'Sophea Meng',
    role: 'Community Officer',
    avatarUrl: 'https://i.pravatar.cc/150?img=47',
    appliedDate: '2 days ago',
    experience: 'No Experience',
    education: 'High School',
    skills: ['Customer Support', 'Communication', 'Khmer Writing'],
    resumeUrl: '',
    status: ApplicationStatus.pending,
  ),
  Applicant(
    id: 'a2',
    name: 'Dara Pich',
    role: 'Community Officer',
    avatarUrl: 'https://i.pravatar.cc/150?img=12',
    appliedDate: '3 days ago',
    experience: '1 Year',
    education: 'Bachelor\'s Degree',
    skills: ['Moderation', 'Communication', 'Social Media'],
    resumeUrl: '',
    status: ApplicationStatus.pending,
  ),
  Applicant(
    id: 'a3',
    name: 'Channary Sok',
    role: 'Community Officer',
    avatarUrl: 'https://i.pravatar.cc/150?img=32',
    appliedDate: '5 days ago',
    experience: 'No Experience',
    education: 'High School',
    skills: ['Customer Support', 'English Writing'],
    resumeUrl: '',
    status: ApplicationStatus.accepted,
  ),
  Applicant(
    id: 'a4',
    name: 'Makara Lim',
    role: 'Community Officer',
    avatarUrl: 'https://i.pravatar.cc/150?img=59',
    appliedDate: '1 week ago',
    experience: '2 Years',
    education: 'Associate Degree',
    skills: ['Moderation', 'Communication', 'Reddit'],
    resumeUrl: '',
    status: ApplicationStatus.rejected,
  ),
  Applicant(
    id: 'a5',
    name: 'Pisey Chan',
    role: 'Community Officer',
    avatarUrl: 'https://i.pravatar.cc/150?img=25',
    appliedDate: '1 week ago',
    experience: 'No Experience',
    education: 'High School',
    skills: ['Customer Support', 'Khmer Writing', 'Empathy'],
    resumeUrl: '',
    status: ApplicationStatus.pending,
  ),
];

final JobPost sampleJob = JobPost(
  id: 9,
  jobTitle: 'Community Officer',
  company: 'Reddit',
  logo: 'assets/logos/reddit.png',
  location: 'Khan Prampir Meakkara, Phnom Penh',
  salaryMin: 4000,
  salaryMax: 9000,
  salaryPeriod: 'per month',
  timeType: 'Part Time',
  workMode: 'Remote',
  category: 'Customer Service',
  vacancy: 1,
  website: 'www.reddit.com',
  jobLevel: 'Internship / OJT',
  experience: 'No Experience',
  education: 'High School',
  postedAt: 'Posted 22 hours ago, ends in 10 Apr.',
  workingDays: 'Mon - Fri',
  workingHours: 'Flexible Hours (20h/week)',
  contacts: [
    {'type': 'Email', 'value': 'reddit-support-kh@reddit.com'},
    {'type': 'Telegram', 'value': '@reddit_community_kh'},
  ],
  jobDescription: [
    'Moderate community discussions and ensure policy compliance.',
    'Engage with users to build a positive community atmosphere.',
    'Handle user inquiries and support tickets.',
    'Assist in community events and platform updates.',
  ],
  minimumQualifications: [
    'Passion for online communities and social media.',
    'Strong written communication skills in English and Khmer.',
    'Ability to handle difficult situations with empathy.',
    'Familiarity with Reddit platform and culture.',
  ],
  perksAndBenefits: [
    'Remote Work',
    'Mental Health Days',
    'Internet Stipend',
    'Flexible Learning Schedule',
  ],
  requiredSkills: ['Customer Support', 'Moderation', 'Communication'],
  about:
      'Reddit is an American social news aggregation and discussion website. This internship role in Cambodia aims to foster growth for local Southeast Asian communities.',
  applicants: sampleApplicants,
);

final List<JobPost> allJobPosts = [
  sampleJob,
  JobPost(
    id: 10,
    jobTitle: 'Flutter Developer',
    company: 'Reddit',
    logo: 'assets/logos/reddit.png',
    location: 'Chamkarmon, Phnom Penh',
    salaryMin: 8000,
    salaryMax: 15000,
    salaryPeriod: 'per month',
    timeType: 'Full Time',
    workMode: 'Hybrid',
    category: 'Technology',
    vacancy: 2,
    website: 'www.reddit.com',
    jobLevel: 'Junior',
    experience: '1-2 Years',
    education: "Bachelor's Degree",
    postedAt: 'Posted 3 days ago, ends in 30 Apr.',
    workingDays: 'Mon - Fri',
    workingHours: '8:00 AM – 5:00 PM',
    contacts: [
      {'type': 'Email', 'value': 'hr@reddit.com'},
    ],
    jobDescription: [
      'Build and maintain Flutter mobile applications.',
      'Collaborate with design and backend teams.',
      'Write clean, testable code with documentation.',
    ],
    minimumQualifications: [
      'Proficiency in Dart and Flutter framework.',
      'Experience with RESTful APIs and state management.',
      'Strong problem-solving skills.',
    ],
    perksAndBenefits: ['Health Insurance', 'Annual Bonus', 'Team Lunch'],
    requiredSkills: ['Flutter', 'Dart', 'Firebase', 'GetX'],
    about: 'Join Reddit\'s engineering team based in Cambodia.',
    applicants: [
      Applicant(
        id: 'b1',
        name: 'Virak Noun',
        role: 'Flutter Developer',
        avatarUrl: 'https://i.pravatar.cc/150?img=8',
        appliedDate: '1 day ago',
        experience: '1 Year',
        education: "Bachelor's Degree",
        skills: ['Flutter', 'Dart', 'Firebase'],
        resumeUrl: '',
        status: ApplicationStatus.pending,
      ),
    ],
    isActive: true,
  ),
];
