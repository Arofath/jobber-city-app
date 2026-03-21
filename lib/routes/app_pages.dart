import 'package:flutter/material.dart';
import 'package:jobber_city_app/routes/app_routes.dart';
import 'package:jobber_city_app/screens/account_setup/choose_job_screen.dart';
import 'package:jobber_city_app/screens/account_setup/city_blank_screen.dart';
import 'package:jobber_city_app/screens/account_setup/select_expertise_screen.dart';
import 'package:jobber_city_app/screens/application_screen/application_stage.dart';
import 'package:jobber_city_app/screens/auth_screen/login_screen.dart';
import 'package:jobber_city_app/screens/auth_screen/register_screen.dart';
import 'package:jobber_city_app/screens/detail_screen/apply_success_screen.dart';
import 'package:jobber_city_app/screens/detail_screen/detail_screen.dart';
import 'package:jobber_city_app/screens/filter_option/filter_option_screen.dart';
import 'package:jobber_city_app/screens/find_employee_screen/applicants_screen.dart';
import 'package:jobber_city_app/screens/find_employee_screen/edit_employer_profile_screen.dart';
import 'package:jobber_city_app/screens/find_employee_screen/employer_main_screen.dart%20.dart';
import 'package:jobber_city_app/screens/find_employee_screen/employer_profile_screen.dart';
import 'package:jobber_city_app/screens/find_employee_screen/post_job_screen.dart';
import 'package:jobber_city_app/screens/find_employee_screen/recruit_screen.dart';
import 'package:jobber_city_app/screens/main_screen/main_screen.dart';
import 'package:jobber_city_app/screens/notification_screen/notification_screen.dart';
import 'package:jobber_city_app/screens/onboarding_screen.dart/onboarding_screen.dart';
import 'package:jobber_city_app/screens/profile/affiliations_screen.dart';
import 'package:jobber_city_app/screens/profile/awards_achievements_screen.dart';
import 'package:jobber_city_app/screens/profile/certifi_and_licen_screen.dart';
import 'package:jobber_city_app/screens/profile/cv_and_resume_screen.dart';
import 'package:jobber_city_app/screens/profile/edit_contact_info_screen.dart';
import 'package:jobber_city_app/screens/profile/edit_profile_screen.dart';
import 'package:jobber_city_app/screens/profile/education_screen.dart';
import 'package:jobber_city_app/screens/profile/exected_salary_screen.dart';
import 'package:jobber_city_app/screens/profile/languages_screen.dart';
import 'package:jobber_city_app/screens/profile/organization_activities_screen.dart';
import 'package:jobber_city_app/screens/profile/professional_exams_screen.dart';
import 'package:jobber_city_app/screens/profile/profile_screen.dart';
import 'package:jobber_city_app/screens/profile/project_screen.dart';
import 'package:jobber_city_app/screens/profile/references_screen.dart';
import 'package:jobber_city_app/screens/profile/seminars_trainings_screen.dart';
import 'package:jobber_city_app/screens/profile/skill_screen.dart';
import 'package:jobber_city_app/screens/profile/summary_screen.dart';
import 'package:jobber_city_app/screens/profile/volunteering_exper_screen.dart';
import 'package:jobber_city_app/screens/profile/work_experience_screen.dart';
import 'package:jobber_city_app/screens/recent_job_screen/recent_job_screen.dart';
import 'package:jobber_city_app/screens/search_screen/search_screen.dart';
import 'package:jobber_city_app/screens/setting/about_us_screen.dart';
import 'package:jobber_city_app/screens/setting/application_issues_screen.dart';
import 'package:jobber_city_app/screens/setting/customer_service_screen.dart';
import 'package:jobber_city_app/screens/setting/deactivate_account_screen.dart';
import 'package:jobber_city_app/screens/setting/help_center_screen.dart';
import 'package:jobber_city_app/screens/setting/invite_friends_screen.dart';
import 'package:jobber_city_app/screens/setting/job_seeking_status_screem.dart';
import 'package:jobber_city_app/screens/setting/language_screen.dart';
import 'package:jobber_city_app/screens/setting/linked_account_screen.dart';
import 'package:jobber_city_app/screens/setting/notification_setting_screen.dart';
import 'package:jobber_city_app/screens/setting/personal_information_screen.dart';
import 'package:jobber_city_app/screens/setting/privacy_policy_screen.dart';
import 'package:jobber_city_app/screens/setting/rate_us_screen.dart';
import 'package:jobber_city_app/screens/setting/security_screen.dart';
import 'package:jobber_city_app/screens/setting/setting_screen.dart';
import 'package:jobber_city_app/screens/setting/terms_of_services_screen.dart';
import 'package:jobber_city_app/screens/setting/theme_mode_screen.dart';
import 'package:jobber_city_app/screens/splash_screen/splash_screen.dart';

class AppPages {
  static const INITIAL = AppRoutes.SplashScreen;

  static Map<String, Widget Function(BuildContext)> routes = {
    AppRoutes.SplashScreen: (context) => const SplashScreen(),
    AppRoutes.OnboardingScreen: (context) => const OnboardingScreen(),

    AppRoutes.LoginScreen: (context) => const LoginScreen(),
    AppRoutes.RegisterScreen: (context) => const RegisterScreen(),

    AppRoutes.CityBlankScreen: (context) => const CityBlankScreen(),
    AppRoutes.SelectExpertiseScreen: (context) => const SelectExpertiseScreen(),
    AppRoutes.ChooseJobScreen: (context) => const ChooseJobScreen(),

    AppRoutes.MainScreen: (context) => const MainScreen(),
    AppRoutes.NotificationScreen: (context) => const NotificationScreen(),
    AppRoutes.RecentJobScreen: (context) => const RecentJobScreen(),
    AppRoutes.SearchScreen: (context) => const SearchScreen(),
    AppRoutes.FilterOptionScreen: (context) => const FilterOptionScreen(),
    AppRoutes.DetailScreen: (context) => const DetailScreen(),
    AppRoutes.ApplySuccessScreen: (context) => const ApplySuccessScreen(),

    // Application
    AppRoutes.ApplicationStage: (context) => const ApplicationStage(),

    // ====================== Setting ======================
    AppRoutes.language: (context) => const LanguageScreen(),
    AppRoutes.applicationIssues: (context) => const ApplicationIssuesScreen(),
    AppRoutes.termsOfService: (context) => const TermsOfServicesScreen(),
    AppRoutes.privacyPolicy: (context) => const PrivacyPolicyScreen(),
    AppRoutes.rateUs: (context) => const RateUsScreen(),
    AppRoutes.themeMode: (context) => const ThemeModeScreen(),
    AppRoutes.setting: (context) => const SettingScreen(),
    AppRoutes.jobSeekingStatus: (context) => const JobSeekingStatusScreem(),
    AppRoutes.personalInfo: (context) => const PersonalInformationScreen(),
    AppRoutes.notificationSettingScreen: (context) =>
        const NotificationSettingScreen(),
    AppRoutes.security: (context) => const SecurityScreen(),
    AppRoutes.helpCenter: (context) => const HelpCenterScreen(),
    AppRoutes.inviteFriends: (context) => const InviteFriendsScreen(),
    AppRoutes.deactivateAccount: (context) => DeactivateAccountScreen(),
    AppRoutes.customerSevice: (context) => const CustomerServiceScreen(),
    AppRoutes.linkededAccount: (context) => const LinkedAccountScreen(),
    AppRoutes.aboutUs: (context) => const AboutUsScreen(),

    // ====================== Profile ======================
    AppRoutes.profile: (context) => ProfileScreen(),
    AppRoutes.editProfile: (context) => EditProfileScreen(),
    AppRoutes.editContactInfo: (context) => EditContactInfoScreen(),
    AppRoutes.summary: (context) => SummaryScreen(),
    AppRoutes.exectedSalary: (context) => ExectedSalaryScreen(),
    AppRoutes.workExperience: (context) => WorkExperienceScreen(),
    AppRoutes.education: (context) => EducationScreen(),
    AppRoutes.project: (context) => ProjectScreen(),
    AppRoutes.certifiAndLicen: (context) => CertifiAndLicenScreen(),
    AppRoutes.volunteeringExper: (context) => VolunteeringExperScreen(),
    AppRoutes.professionalExams: (context) => ProfessionalExamsScreen(),
    AppRoutes.awardsAchievements: (context) => AwardsAchievementsScreen(),
    AppRoutes.seminarsTrainings: (context) => SeminarsTrainingsScreen(),
    AppRoutes.organizationActivities: (context) =>
        OrganizationActivitiesScreen(),
    AppRoutes.languages: (context) => LanguagesScreen(),
    AppRoutes.skill: (context) => SkillScreen(),
    AppRoutes.affiliations: (context) => AffiliationsScreen(),
    AppRoutes.references: (context) => ReferencesScreen(),
    AppRoutes.cvAndResume: (context) => CvAndResumeScreen(),

    // ====================== Employer ======================
    AppRoutes.employerMainScreen: (context) => const EmployerMainScreen(),
    AppRoutes.applicantsScreen: (context) => const ApplicantsScreen(),
    AppRoutes.recruitScreen: (context) => const RecruitScreen(),
    AppRoutes.employerProfileScreen: (context) => const EmployerProfileScreen(),
    AppRoutes.postJobScreen: (context) => const PostJobScreen(),
    AppRoutes.editEmployerProfileScreen: (context) =>
        const EditEmployerProfileScreen(),
  };
}
