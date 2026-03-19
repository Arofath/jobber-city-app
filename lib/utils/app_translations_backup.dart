import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    // ════════════════════════════════════════════════════
    // ENGLISH
    // ════════════════════════════════════════════════════
    'en_US': {
      // Select Expertise
      'expertise_title': 'What is Your Expertise?',
      'expertise_subtitle': 'Please select your field of expertise (up to 5)',
      'expertise_selected': '@count / 5 selected',
      'continue': 'Continue',
      // Filter
      'per_month': 'per month',
      'full_time': 'Full Time',
      'part_time': 'Part Time',
      'freelance': 'Freelance',
      'onsite': 'Onsite',
      'remote': 'Remote',
      'email': 'Email',
      'phone': 'Phone',
      'telegram': 'Telegram',
      'linkedin': 'LinkedIn',
      'mon_sat': 'Mon - Sat',
      'mon_fri': 'Mon - Fri',
      'saturday': 'Saturday',
      'flexible_hours': 'Flexible Working Hours',

      // --- Locations ---
      'loc_russey_keo': 'Russey Keo, Phnom Penh',
      'loc_daun_penh': 'Daun Penh, Phnom Penh',
      'loc_toul_kork': 'Toul Kork, Phnom Penh',
      'loc_7_makara': '7 Makara, Phnom Penh',
      'loc_kong_meas': 'Kong Meas, Kampong Cham',
      'loc_chbar_ampov': 'Chbar Ampov, Phnom Penh',
      'loc_mean_chey': 'Mean Chey, Phnom Penh',
      'loc_srey_sonthor': 'Srey Sonthor, Kampong Cham',
      'loc_sen_sok': 'Sen Sok, Phnom Penh',

      // --- Job Levels ---
      'associate_supervisor': 'Associate / Supervisor',
      'mid_senior_level': 'Mid-Senior Level',
      'manager': 'Manager',
      'director_executive': 'Director / Executive',
      'internship': 'Internship / OJT',

      // --- Education ---
      'bachelor_degree': "Bachelor's Degree",
      'master_degree': "Master's Degree",
      'doctoral_degree': 'Doctoral Degree',
      'high_school': 'High School',

      // --- Experience ---
      'exp_1_3_years': '1 - 3 Years',
      'exp_2_5_years': '2 - 5 Years',
      'exp_3_5_years': '3 - 5 Years',
      'exp_4_6_years': '4 - 6 Years',
      'exp_5_7_years': '5 - 7 Years',
      'exp_5_8_years': '5 - 8 Years',
      'exp_more_than_10': 'More Than 10 Years',
      'no_experience': 'No Experience',

      // --- Categories ---
      'design': 'Design',
      'marketing': 'Marketing',
      'technology': 'Technology',
      'engineering': 'Engineering',
      'customer_service': 'Customer Service',

      // --- Date/Status Snippets ---
      'posted_10_days_ago': 'Posted 10 days ago, ends in 31 Dec.',
      'posted_2_days_ago': 'Posted 2 days ago, ends in 15 Jan.',
      'posted_5_days_ago': 'Posted 5 days ago, ends in 20 Feb.',
      'posted_1_day_ago': 'Posted 1 day ago, ends in 10 Mar.',
      'posted_4_days_ago': 'Posted 4 days ago, ends in 15 Jul.',
      'posted_3_days_ago': 'Posted 3 days ago, ends in 12 May.',
      'posted_1_week_ago': 'Posted 1 week ago, ends in 30 Aug.',
      'posted_2_weeks_ago': 'Posted 2 weeks ago, ends in 01 Jun.',
      'posted_22_hours_ago': 'Posted 22 hours ago, ends in 10 Apr.',
      'posted_6_days_ago': 'Posted 6 days ago, ends in 10 Sep.',

      // --- About Company Sections ---
      'about_google':
          'Google LLC is an American multinational technology company that focuses on search engine technology, online advertising, cloud computing, computer software, quantum computing, e-commerce, artificial intelligence, and consumer electronics.',
      'about_paypal':
          'PayPal Holdings, Inc. is an American multinational financial technology company operating an online payments system. Our Cambodia branch focuses on expanding digital payment solutions for local businesses and freelancers.',
      'about_pinterest':
          'Pinterest is a visual discovery engine for finding ideas like recipes, home and style inspiration, and more. Our Phnom Penh creative hub focuses on localized visual content for the region.',
      'about_apple':
          'Apple Inc. designs, manufactures, and markets smartphones, personal computers, tablets, wearables, and accessories worldwide. Our freelance network supports global operations from various regions including Southeast Asia.',
      'about_spotify':
          'Spotify is a proprietary Swedish audio streaming and media services provider. Our Phnom Penh engineering hub focuses on maintaining the highest quality standards for our localized services in Southeast Asia.',
      'about_microsoft':
          'Microsoft Corporation is an American multinational technology corporation. Our remote engineering teams in Cambodia contribute to global cloud and productivity solutions.',
      'about_coke':
          'The Coca-Cola Company is an American multinational beverage corporation. Our Cambodia operation is committed to bringing our global brands to the local market with a focus on sustainability.',
      'about_meta':
          'Meta Platforms, Inc. builds technologies that help people connect. Our Data Science hub in Phnom Penh leads advanced analytics for the APAC region.',
      'about_reddit':
          'Reddit is an American social news aggregation and discussion website. This internship role in Cambodia aims to foster growth for local Southeast Asian communities.',
      'about_amazon':
          'Amazon.com, Inc. is an American multinational technology company. Our engineering presence in Cambodia focuses on enhancing cloud infrastructure and global logistics systems.',

      // --- Benefits ---
      'benefit_medical': 'Medical / Health Insurance',
      'benefit_vision': 'Medical, Prescription, or Vision Plans',
      'benefit_bonus': 'Performance Bonus',
      'benefit_sick_leave': 'Paid Sick Leave',
      'benefit_vacation': 'Paid Vacation Leave',
      'benefit_transport': 'Transportation Allowances',
      'benefit_equity': 'Equity Incentives',
      'benefit_wellness': 'Global Wellness Programs',
      'benefit_dev_budget': 'Learning and Development Budget',
      'benefit_family_medical': 'Family Medical Cover',
      'benefit_creative_env': 'Creative Work Environment',
      'benefit_insurance': 'Insurance and Health Fund',
      'benefit_freelance_rate': 'Competitive Freelance Rates',
      'benefit_anywhere': 'Work from Anywhere',
      'benefit_global_exposure': 'Exposure to Global Projects',
      'benefit_apple_discount': 'Discount on Apple Products',
      'benefit_spotify': 'Free Spotify Premium Subscription',
      'benefit_fitness': 'Monthly Fitness & Gym Allowance',
      'benefit_stock': 'Stock Options',
      'benefit_hsa': 'Health Savings Account',
      'benefit_reimbursement': 'Education Reimbursement',
      'benefit_stipend': 'Home Office Stipend',
      'benefit_travel': 'Travel Allowance',
      'benefit_childcare': 'Childcare Vouchers',
      'benefit_meals': 'Onsite Meals (For Office Visits)',
      'benefit_relocation': 'Relocation Support',
      'benefit_remote': 'Full Remote Flexibility',
      'benefit_mental_health': 'Mental Health Days',
      'benefit_internet': 'Internet Stipend',
      'benefit_flexible_learning': 'Flexible Learning Schedule',
      'benefit_discount': 'Employee Discount on Amazon products',
      'benefit_training': 'Professional Training Fund',

      // --- Generic Description/Qualification Snippets (Examples) ---
      'desc_google_1':
          'Able to run design sprint to deliver the best user experience based on research.',
      'qual_google_1': 'Experience as UI/UX Designer for 2+ years.',
      // ... and so on for all your IDs
      // Home
      'home_search_hint': 'Search for jobs or companies',
      'recommendation': 'Recommendation',
      'see_all': 'See All',
      'recent_jobs': 'Recent Jobs',
      'no_matching_jobs': 'No matching jobs found.',
      'all': 'All',
      // Job Categories (Example keys)
      'design': 'Design',
      'technology': 'Technology',
      'per_month': '/ month',
      'greeting_morning': 'Good Morning 👋',
      'greeting_afternoon': 'Good Afternoon 👋',
      'greeting_evening': 'Good Evening 👋',
      // Bookmark Screen
      'saved_jobs_title': 'Saved Jobs',
      'search_jobs_hint': 'Search for jobs or companies',
      'no_saved_jobs': 'No saved jobs yet',
      'remove_bookmark_title': 'Remove Bookmark?',
      'remove_bookmark_desc':
          "Are you sure you want to remove '@job' from your saved jobs?",
      'cancel': 'Cancel',
      'remove': 'Remove',

      // Filter Option Screen
      'filter_options': 'Filter Options',
      'location_salary': 'Location & Salary',
      'select_province': 'Select Province',
      'work_type': 'Work Type',
      'job_level': 'Job Level',
      'employment_type': 'Employment Type',
      'experience': 'Experience',
      'education': 'Education',
      'job_function': 'Job Function',
      'reset': 'Reset',
      'apply': 'Apply',
      'onsite': 'Onsite',
      'remote': 'Remote',
      'all': 'All',
      'all_salaries': 'All Salaries',
      'cambodia': 'Cambodia',
      'per_month': 'per month',

      // CityBlankScreen
      'city_title': 'Your City',
      'city_search_hint': 'Search city...',
      'city_not_found': 'No city found',
      'city_continue': 'Continue',
      'city_phnom_penh': 'Phnom Penh',
      'city_siem_reap': 'Siem Reap',
      'city_banteay_meanchey': 'Banteay Meanchey',
      'city_battambang': 'Battambang',
      'city_kampong_cham': 'Kampong Cham',
      'city_kampong_chhnang': 'Kampong Chhnang',
      'city_kampong_speu': 'Kampong Speu',
      'city_kampong_thom': 'Kampong Thom',
      'city_kampot': 'Kampot',
      'city_kandal': 'Kandal',
      'city_kep': 'Kep',
      'city_koh_kong': 'Koh Kong',
      'city_kratie': 'Kratie',
      'city_mondulkiri': 'Mondulkiri',
      'city_oddar_meanchey': 'Oddar Meanchey',
      'city_pailin': 'Pailin',
      'city_preah_sihanouk': 'Preah Sihanouk',
      'city_preah_vihear': 'Preah Vihear',
      'city_prey_veng': 'Prey Veng',
      'city_pursat': 'Pursat',
      'city_ratanakiri': 'Ratanakiri',
      'city_stung_treng': 'Stung Treng',
      'city_svay_rieng': 'Svay Rieng',
      'city_takeo': 'Takeo',
      'city_tboung_khmum': 'Tboung Khmum',

      // Register
      'create_account': 'Create New Account',
      'first_name': 'First Name',
      'last_name': 'Last Name',
      'email': 'Email',
      'password': 'Password',
      'confirm_password': 'Confirm Password',
      'remember_me': 'Remember Me',
      'sign_up': 'Sign Up',
      'or_continue': 'Or Continue With',
      'have_account': 'Have an account?',
      'sign_in': 'Sign In',

      // Login
      'login_title': 'Login To Your Account',
      'email_hint': 'Email',
      'password_hint': 'Password',
      'remember_me': 'Remember Me',
      'forgot_password': 'Forgot Password?',
      'sign_in': 'Sign In',
      'or_continue': 'Or Continue With',
      'no_account': "Don't have an account?",
      'sign_up': 'Sign Up',

      'language_title': 'Language',
      'language_subtitle': 'Choose your preferred language',
      'lang_english': 'English',
      'lang_english_native': 'English (United States)',
      'lang_khmer': 'ភាសាខ្មែរ',
      'lang_khmer_native': 'Khmer (Cambodia)',
      'lang_selected_en': 'English selected',
      'lang_selected_km': 'Khmer selected',

      // Setting screen
      'lang_desc_en':
          'The app will display all content in English (United States).',
      'lang_desc_km': 'The app will display all content in Khmer (Cambodia).',
      'settings': 'Settings',
      'job_seeking_status': 'Job Seeking Status',
      'account': 'Account',
      'personal_information': 'Personal Information',
      'linked_accounts': 'Linked Accounts',
      'general': 'General',
      'notification': 'Notifications',
      'application_issues': 'App Issues',
      'security': 'Security',
      'language': 'Language',
      'dark_mode_setting': 'Dark Mode',
      'invite_friends': 'Invite Friends',
      'rate_us': 'Rate Us',
      'about': 'About',
      'privacy_policy': 'Privacy Policy',
      'terms_of_service': 'Terms of Service',
      'about_us': 'About Us',
      'deactivate_account': 'Deactivate Account',
      'logout': 'Logout',
      'logout_confirm': 'Are you sure you want to log out?',
      'cancel': 'Cancel',
      'yes_logout': 'Yes, Logout',
      'profile_completed': 'Profile Completed!',
      'profile_completed_desc':
          'A complete profile increases your chances of being noticed by recruiters.',

      // Job Seeking status
      'status_active': 'Actively looking for jobs',
      'status_active_desc':
          'I am actively looking for job right now, and I would like to accept job invitations.',
      'status_passive': 'Passively looking for jobs',
      'status_passive_desc':
          'I\'m not looking for a job right now, but I am interested to accept job invitations.',
      'status_none': 'Not looking for jobs',
      'status_none_desc':
          'I\'m not looking for a job right now, please don\'t send me job invitations.',
      'save': 'Save',

      // PersonalInformationScreen
      'personal_info_title': 'Personal Information',
      'full_name': 'Full Name',
      'nick_name': 'Nick Name',
      'dob': 'Date of Birth',
      'gender': 'Gender',
      'male': 'Male',
      'female': 'Female',
      'select_gender': 'Select Gender',
      'email': 'Email',
      'phone_number': 'Phone Number',
      'select_city': 'Select City',
      'job_title': 'Job title',
      'save': 'Save',
      // Cities
      'city_phnom_penh': 'Phnom Penh',
      'city_banteay_meanchey': 'Banteay Meanchey',
      'city_battambang': 'Battambang',
      'city_kampong_cham': 'Kampong Cham',
      'city_kampong_chhnang': 'Kampong Chhnang',
      'city_kampong_speu': 'Kampong Speu',
      'city_kampong_thom': 'Kampong Thom',
      'city_kampot': 'Kampot',
      'city_kandal': 'Kandal',
      'city_kep': 'Kep',
      'city_koh_kong': 'Koh Kong',
      'city_kratie': 'Kratie',
      'city_mondulkiri': 'Mondulkiri',
      'city_oddar_meanchey': 'Oddar Meanchey',
      'city_pailin': 'Pailin',
      'city_preah_sihanouk': 'Preah Sihanouk',
      'city_preah_vihear': 'Preah Vihear',
      'city_prey_veng': 'Prey Veng',
      'city_pursat': 'Pursat',
      'city_ratanakiri': 'Ratanakiri',
      'city_siem_reap': 'Siem Reap',
      'city_stung_treng': 'Stung Treng',
      'city_svay_rieng': 'Svay Rieng',
      'city_takeo': 'Takeo',
      'city_tboung_khmum': 'Tboung Khmum',

      // Linked Accounts
      'linked_accounts_title': 'Linked Accounts',
      'google': 'Google',
      'apple': 'Apple',
      'facebook': 'Facebook',
      'twitter': 'Twitter',
      'linkedin': 'LinkedIn',

      // NotificationSettingScreen
      'notification_title': 'Notifications',
      'gen_noti': 'General Notification',
      'sound': 'Sound',
      'vibrate': 'Vibrate',
      'job_remind': 'Notify me for job recommendations',
      'job_invite': 'Notify me for job invitations',
      'view_profile': 'Notify me when recruiters view my profile',
      'app_update': 'App Update',
      'new_service': 'New Services Available',
      'new_tips': 'New Tips Available',

      //SecurityScreen
      'security_title': 'Security',
      'remember_me': 'Remember me',
      'biometric_id': 'Biometric ID',
      'face_id': 'Face ID',
      'google_auth': 'Google Authenticator',
      'change_pin': 'Change PIN',
      'change_password': 'Change Password',

      // ThemeModeScreen
      'appearance_title': 'Appearance',
      'appearance_sub': 'Choose how Jobber looks to you',
      'light_mode': 'Light Mode',
      'dark_mode': 'Dark Mode',
      'system_default': 'System Default',
      'light_desc':
          'Always use the light theme regardless of your device settings.',
      'dark_desc':
          'Always use the dark theme regardless of your device settings.',
      'system_desc':
          'Automatically switch between light and dark based on your device\'s system settings.',
      'snack_system': 'Following system theme',
      'snack_light': 'Light mode activated',
      'snack_dark': 'Dark mode activated',

      // Invite Friends
      'invite_friends_title': 'Invite Friends',
      'invite': 'Invite',
      'invited': 'Invited',

      // RateUsScreen
      'rate_us_title': 'Rate Us',
      'enjoying_jobber': 'Enjoying Jobber City?',
      'feedback_improve':
          'Your feedback helps us improve and provide better service',
      'rate_experience': 'Please rate your experience',
      'poor': 'Poor',
      'fair': 'Fair',
      'good': 'Good',
      'very_good': 'Very Good',
      'excellent': 'Excellent',
      'tell_us_more': 'Tell us more about your experience',
      'share_thoughts': 'Share your thoughts...',
      'submit_rating': 'Submit Rating',
      'maybe_later': 'Maybe Later',
      'anonymous_info': 'Your feedback is anonymous and helps us improve',
      'thank_you_rate': 'Thank you for rating us!',

      // PrivacyPolicyScreen
      'privacy_policy_title': 'Privacy Policy',
      'sec_1_title': '1. Introduction',
      'sec_1_body':
          'This Privacy Policy explains how we collect, use, and protect your information when you use the app.',
      'sec_2_title': '2. Information We Collect',
      'sec_2_body':
          'We may collect information you provide such as name, email, phone number, profile details, and usage data to improve the service.',
      'sec_3_title': '3. How We Use Your Information',
      'sec_3_body':
          'We use your information to provide and improve features, personalize your experience, send important notifications, and maintain security.',
      'sec_4_title': '4. Data Sharing',
      'sec_4_body':
          'We do not sell your personal information. We may share data with trusted partners only when needed to operate the app or comply with legal requirements.',
      'sec_5_title': '5. Data Security',
      'sec_5_body':
          'We use reasonable safeguards to protect your information. However, no method of transmission or storage is 100% secure.',
      'sec_6_title': '6. Your Choices',
      'sec_6_body':
          'You may update your profile information at any time. You can also contact support if you want to request access or deletion of your data.',
      'sec_7_title': '7. Changes to This Policy',
      'sec_7_body':
          'We may update this policy from time to time. Please review it periodically for changes.',
      'sec_8_title': '8. Contact Us',
      'sec_8_body':
          'If you have questions about this Privacy Policy, please contact us through the Help Center.',

      // TermsOfServicesScreen
      'terms_title': 'Terms of Service',
      'tos_1_title': '1. Acceptance of Terms',
      'tos_1_body':
          'By accessing or using this app, you agree to be bound by these Terms of Service. If you do not agree, please do not use the app.',
      'tos_2_title': '2. Accounts',
      'tos_2_body':
          'You are responsible for maintaining the confidentiality of your account credentials and for all activity under your account.',
      'tos_3_title': '3. User Content',
      'tos_3_body':
          'You retain ownership of content you submit, but you grant us permission to process it for providing and improving the service.',
      'tos_4_title': '4. Prohibited Activities',
      'tos_4_body':
          'You agree not to misuse the app, including attempting unauthorized access, distributing malware, or violating applicable laws.',
      'tos_5_title': '5. Service Availability',
      'tos_5_body':
          'We may modify, suspend, or discontinue parts of the service at any time. We are not liable for downtime or interruptions.',
      'tos_6_title': '6. Limitation of Liability',
      'tos_6_body':
          'To the maximum extent permitted by law, we are not liable for indirect, incidental, special, or consequential damages.',
      'tos_7_title': '7. Termination',
      'tos_7_body':
          'We may suspend or terminate your access if you violate these terms or if required by law.',
      'tos_8_title': '8. Changes to Terms',
      'tos_8_body':
          'We may update these terms from time to time. Continued use of the app after changes means you accept the updated terms.',

      // DeactivateAccountScreen
      'deactivate_confirm': 'Deactivate Account?',
      'deactivate_desc':
          'You will lose all completed profiles and also all your job applications.',
      'deactivate_btn': 'Deactivate',
      'app_sent': 'Application Sent',
      'app_accepted': 'Application Accepted',
      'app_pending': 'Application Pending',
      'app_rejected': 'Application Rejected',
    },

    // ════════════════════════════════════════════════════
    // KHMER (Refined)
    // ════════════════════════════════════════════════════
    'km_KH': {
      // Select Expertise
      'expertise_title': 'តើអ្វីជាជំនាញឯកទេសរបស់អ្នក?',
      'expertise_subtitle':
          'សូមជ្រើសរើសវិស័យដែលអ្នកជំនាញ (ជ្រើសរើសបានរហូតដល់ ៥)',
      'expertise_selected': 'បានជ្រើសរើស @count / ៥',
      'continue': 'បន្ត',
      // Home
      'home_search_hint': 'ស្វែងរកការងារ ឬក្រុមហ៊ុន...',
      'recommendation': 'ការណែនាំសម្រាប់អ្នក',
      'see_all': 'មើលទាំងអស់',
      'recent_jobs': 'ការងារថ្មីៗ',
      'no_matching_jobs': 'រកមិនឃើញការងារដែលត្រូវគ្នាទេ',
      'all': 'ទាំងអស់',
      // Job Categories
      'design': 'design',
      'technology': 'technology',
      'per_month': '/ ខែ',
      'greeting_morning': 'អរុណសួស្តី 👋',
      'greeting_afternoon': 'ទិវាសួស្តី 👋',
      'greeting_evening': 'សាយ័ណ្ហសួស្តី 👋',
      // Bookmark Screen
      'saved_jobs_title': 'ការងារដែលបានរក្សាទុក',
      'search_jobs_hint': 'ស្វែងរកការងារ ឬក្រុមហ៊ុន',
      'no_saved_jobs': 'មិនទាន់មានការងារដែលបានរក្សាទុកនៅឡើយទេ',
      'remove_bookmark_title': 'លុបការរក្សាទុក?',
      'remove_bookmark_desc':
          "តើអ្នកប្រាកដជាចង់លុបការងារ '@job' ចេញពីបញ្ជីដែលបានរក្សាទុកមែនទេ?",
      'cancel': 'បោះបង់',
      'remove': 'លុបចេញ',

      // Filter Option Screen
      'filter_options': 'ជម្រើសចម្រាញ់',
      'location_salary': 'ទីតាំង និង ប្រាក់បៀវត្ស',
      'select_province': 'ជ្រើសរើសខេត្ត/ក្រុង',
      'work_type': 'ប្រភេទការងារ',
      'job_level': 'កម្រិតការងារ',
      'employment_type': 'ប្រភេទការងារជួល',
      'experience': 'បទពិសោធន៍',
      'education': 'កម្រិតវប្បធម៌',
      'job_function': 'តួនាទីការងារ',
      'reset': 'កំណត់ឡើងវិញ',
      'apply': 'យល់ព្រម',
      'onsite': 'ធ្វើការនៅកន្លែង',
      'remote': 'ធ្វើការពីចម្ងាយ',
      'all_salaries': 'ប្រាក់បៀវត្សទាំងអស់',
      'cambodia': 'ប្រទេសកម្ពុជា',
      'per_month': 'ក្នុងមួយខែ',

      //CityBlankScreen
      'city_title': 'ទីក្រុងរបស់អ្នក',
      'city_search_hint': 'ស្វែងរកទីក្រុង...',
      'city_not_found': 'រកមិនឃើញទីក្រុងទេ',
      'city_continue': 'បន្ត',
      'city_phnom_penh': 'ភ្នំពេញ',
      'city_banteay_meanchey': 'បន្ទាយមានជ័យ',
      'city_battambang': 'បាត់ដំបង',
      'city_kampong_cham': 'កំពង់ចាម',
      'city_kampong_chhnang': 'កំពង់ឆ្នាំង',
      'city_kampong_speu': 'កំពង់ស្ពឺ',
      'city_kampong_thom': 'កំពង់ធំ',
      'city_kampot': 'កំពត',
      'city_kandal': 'កណ្តាល',
      'city_kep': 'កែប',
      'city_koh_kong': 'កោះកុង',
      'city_kratie': 'ក្រចេះ',
      'city_mondulkiri': 'មណ្ឌលគិរី',
      'city_oddar_meanchey': 'ឧត្តរមានជ័យ',
      'city_pailin': 'ប៉ៃលិន',
      'city_preah_sihanouk': 'ព្រះសីហនុ',
      'city_preah_vihear': 'ព្រះវិហារ',
      'city_prey_veng': 'ព្រៃវែង',
      'city_pursat': 'ពោធិ៍សាត់',
      'city_ratanakiri': 'រតនគិរី',
      'city_siem_reap': 'សៀមរាប',
      'city_stung_treng': 'ស្ទឹងត្រែង',
      'city_svay_rieng': 'ស្វាយរៀង',
      'city_takeo': 'តាកែវ',
      'city_tboung_khmum': 'ត្បូងឃ្មុំ',
      // Register
      'create_account': 'បង្កើតគណនីថ្មី',
      'first_name': 'នាមខ្លួន',
      'last_name': 'នាមត្រកូល',
      'email': 'អ៊ីមែល',
      'password': 'ពាក្យសម្ងាត់',
      'confirm_password': 'បញ្ជាក់ពាក្យសម្ងាត់',
      'remember_me': 'ចងចាំខ្ញុំ',
      'sign_up': 'ចុះឈ្មោះ',
      'or_continue': 'ឬបន្តជាមួយ',
      'have_account': 'មានគណនីរួចហើយមែនទេ?',
      'sign_in': 'ចូលប្រើប្រាស់',
      // Login
      'login_title': 'ចូលទៅកាន់គណនីរបស់អ្នក',
      'email_hint': 'អ៊ីមែល',
      'password_hint': 'ពាក្យសម្ងាត់',
      'remember_me': 'ចងចាំខ្ញុំ',
      'forgot_password': 'ភ្លេចពាក្យសម្ងាត់?',
      'sign_in': 'ចូលប្រើប្រាស់',
      'or_continue': 'ឬបន្តជាមួយ',
      'no_account': "មិនទាន់មានគណនីមែនទេ?",
      'sign_up': 'ចុះឈ្មោះ',

      // ── Language screen ──────────────────────────────
      'language_title': 'ភាសា',
      'language_subtitle': 'សូមជ្រើសរើសភាសាដែលអ្នកចង់ប្រើ',
      'lang_english': 'English',
      'lang_english_native': 'អង់គ្លេស (សហរដ្ឋអាមេរិក)',
      'lang_khmer': 'ភាសាខ្មែរ',
      'lang_khmer_native': 'ខ្មែរ (កម្ពុជា)',
      'lang_selected_en': 'បានជ្រើសរើសភាសាអង់គ្លេស',
      'lang_selected_km': 'បានជ្រើសរើសភាសាខ្មែរ',
      'lang_desc_en': 'កម្មវិធីនឹងបង្ហាញខ្លឹមសារជាភាសាអង់គ្លេស។',
      'lang_desc_km': 'កម្មវិធីនឹងបង្ហាញខ្លឹមសារជាភាសាខ្មែរ។',

      'settings': 'ការកំណត់',
      'job_seeking_status': 'ស្ថានភាពស្វែងរកការងារ',
      'account': 'គណនី',
      'personal_information': 'ព័ត៌មានផ្ទាល់ខ្លួន',
      'linked_accounts': 'គណនីដែលបានភ្ជាប់',
      'general': 'ទូទៅ',
      'notification': 'ការជូនដំណឹង',
      'application_issues':
          'បញ្ហាកម្មវិធី', // Changed from Application Form to App Issue
      'security': 'សុវត្ថិភាព',
      'language': 'ភាសា',
      'dark_mode_setting': 'មុខងារងងឹត',
      'invite_friends': 'ណែនាំមិត្តភក្តិ',
      'rate_us': 'វាយតម្លៃកម្មវិធី',
      'about': 'អំពី',
      'privacy_policy': 'គោលការណ៍ឯកជនភាព',
      'terms_of_service': 'លក្ខខណ្ឌប្រើប្រាស់',
      'about_us': 'អំពីយើង',
      'deactivate_account': 'បិទគណនី',
      'logout': 'ចាកចេញពីគណនី',

      // ── Logout bottom sheet ───────────────────────────
      'logout_confirm': 'តើអ្នកពិតជាចង់ចាកចេញមែនទេ?',
      'cancel': 'បោះបង់',
      'yes_logout': 'ចាកចេញ',

      // ── Profile card ──────────────────────────────────
      'profile_completed': 'បំពេញព័ត៌មានរួចរាល់!',
      'profile_completed_desc':
          'ការបំពេញព័ត៌មានបានពេញលេញ ជួយឱ្យអ្នកមានឱកាសខ្ពស់ក្នុងការទទួលបានការចាប់អារម្មណ៍ពីអ្នកជ្រើសរើសបុគ្គលិក។',
      // Job Seeking status
      // Add these to 'km_KH'
      'status_active': 'កំពុងស្វែងរកការងារយ៉ាងសកម្ម',
      'status_active_desc':
          'ខ្ញុំកំពុងស្វែងរកការងារនៅពេលនេះ ហើយខ្ញុំចង់ទទួលបានការអញ្ជើញឱ្យចូលធ្វើការ។',
      'status_passive': 'ស្វែងរកការងារតាមការគួរ',
      'status_passive_desc':
          'ខ្ញុំមិនទាន់ស្វែងរកការងារខ្លាំងក្លានោះទេ ប៉ុន្តែខ្ញុំរីករាយនឹងទទួលពិចារណារាល់ការអញ្ជើញ។',
      'status_none': 'មិនស្វែងរកការងារទេ',
      'status_none_desc':
          'បច្ចុប្បន្នខ្ញុំមិនស្វែងរកការងារទេ សូមកុំផ្ញើការអញ្ជើញការងារមកកាន់ខ្ញុំ។',
      'save': 'រក្សាទុក',

      // PersonalInformationScreen
      'personal_info_title': 'ព័ត៌មានផ្ទាល់ខ្លួន',
      'full_name': 'ឈ្មោះពេញ',
      'nick_name': 'ឈ្មោះហៅក្រៅ',
      'dob': 'ថ្ងៃខែឆ្នាំកំណើត',
      'gender': 'ភេទ',
      'male': 'ប្រុស',
      'female': 'ស្រី',
      'select_gender': 'ជ្រើសរើសភេទ',
      'email': 'អ៊ីមែល',
      'phone_number': 'លេខទូរស័ព្ទ',
      'select_city': 'ជ្រើសរើសក្រុង/ខេត្ត',
      'job_title': 'តួនាទីការងារ',
      'save': 'រក្សាទុក',
      // Cities
      'city_phnom_penh': 'ភ្នំពេញ',
      'city_banteay_meanchey': 'បន្ទាយមានជ័យ',
      'city_battambang': 'បាត់ដំបង',
      'city_kampong_cham': 'កំពង់ចាម',
      'city_kampong_chhnang': 'កំពង់ឆ្នាំង',
      'city_kampong_speu': 'កំពង់ស្ពឺ',
      'city_kampong_thom': 'កំពង់ធំ',
      'city_kampot': 'កំពត',
      'city_kandal': 'កណ្តាល',
      'city_kep': 'កែប',
      'city_koh_kong': 'កោះកុង',
      'city_kratie': 'ក្រចេះ',
      'city_mondulkiri': 'មណ្ឌលគិរី',
      'city_oddar_meanchey': 'ឧត្តរមានជ័យ',
      'city_pailin': 'ប៉ៃលិន',
      'city_preah_sihanouk': 'ព្រះសីហនុ',
      'city_preah_vihear': 'ព្រះវិហារ',
      'city_prey_veng': 'ព្រៃវែង',
      'city_pursat': 'ពោធិ៍សាត់',
      'city_ratanakiri': 'រតនគិរី',
      'city_siem_reap': 'សៀមរាប',
      'city_stung_treng': 'ស្ទឹងត្រែង',
      'city_svay_rieng': 'ស្វាយរៀង',
      'city_takeo': 'តាកែវ',
      'city_tboung_khmum': 'ត្បូងឃ្មុំ',

      // Linked Accounts
      'linked_accounts_title': 'គណនីដែលបានភ្ជាប់',
      'google': 'Google',
      'apple': 'Apple',
      'facebook': 'Facebook',
      'twitter': 'Twitter',
      'linkedin': 'LinkedIn',

      // NotificationSettingScreen
      'notification_title': 'ការជូនដំណឹង',
      'gen_noti': 'ការជូនដំណឹងទូទៅ',
      'sound': 'សំឡេង',
      'vibrate': 'ញ័រ',
      'job_remind': 'ជូនដំណឹងនៅពេលមានការណែនាំការងារ',
      'job_invite': 'ជូនដំណឹងនៅពេលមានការអញ្ជើញការងារ',
      'view_profile': 'ជូនដំណឹងនៅពេលអ្នកជ្រើសរើសបុគ្គលិកចូលមើលប្រវត្តិរូបខ្ញុំ',
      'app_update': 'ការធ្វើបច្ចុប្បន្នភាពកម្មវិធី',
      'new_service': 'សេវាកម្មថ្មីៗដែលមាន',
      'new_tips': 'គន្លឹះថ្មីៗដែលមាន',

      // SecurityScreen
      'security_title': 'សុវត្ថិភាព',
      'remember_me': 'ចងចាំខ្ញុំ',
      'biometric_id': 'សម្គាល់ជីវមាត្រ (Biometric)',
      'face_id': 'ស្កេនមុខ (Face ID)',
      'google_auth': 'កម្មវិធី Google Authenticator',
      'change_pin': 'ប្តូរលេខកូដ PIN',
      'change_password': 'ប្តូរពាក្យសម្ងាត់',

      // ThemeModeScreen
      'appearance_title': 'ការបង្ហាញ',
      'appearance_sub': 'ជ្រើសរើសរបៀបបង្ហាញសម្រាប់កម្មវិធីរបស់អ្នក',
      'light_mode': 'ពន្លឺ',
      'dark_mode': 'ងងឹត',
      'system_default': 'តាមប្រព័ន្ធទូរស័ព្ទ',
      'light_desc':
          'ប្រើប្រាស់រូបរាងភ្លឺជានិច្ច ទោះបីជាការកំណត់ទូរស័ព្ទរបស់អ្នកបែបណាក៏ដោយ។',
      'dark_desc':
          'ប្រើប្រាស់រូបរាងងងឹតជានិច្ច ទោះបីជាការកំណត់ទូរស័ព្ទរបស់អ្នកបែបណាក៏ដោយ។',
      'system_desc':
          'ប្តូររវាងរូបរាងភ្លឺ និងងងឹតដោយស្វ័យប្រវត្តិ ផ្អែកលើការកំណត់ប្រព័ន្ធទូរស័ព្ទរបស់អ្នក។',
      'snack_system': 'កំណត់តាមប្រព័ន្ធទូរស័ព្ទរួចរាល់',
      'snack_light': 'បើកដំណើរការមុខងារពន្លឺ',
      'snack_dark': 'បើកដំណើរការមុខងារងងឹត',

      // Invite Friends
      'invite_friends_title': 'ណែនាំមិត្តភក្តិ', // Changed to "Refer Friends"
      'invite': 'ណែនាំ',
      'invited': 'បានណែនាំ',
      // RateUsScreen
      'rate_us_title': 'វាយតម្លៃកម្មវិធី',
      'enjoying_jobber': 'តើអ្នកពេញចិត្ត Jobber City ដែរឬទេ?',
      'feedback_improve':
          'មតិកែលម្អរបស់អ្នកជួយយើងឱ្យកាន់តែប្រសើរ និងផ្តល់សេវាកម្មបានល្អជាងមុន',
      'rate_experience': 'សូមផ្ដល់ការវាយតម្លៃរបស់អ្នក',
      'poor': 'ស្ទើរ',
      'fair': 'មធ្យម',
      'good': 'ល្អ',
      'very_good': 'ល្អណាស់',
      'excellent': 'ល្អបំផុត',
      'tell_us_more': 'ប្រាប់យើងបន្ថែមអំពីបទពិសោធន៍របស់អ្នក',
      'share_thoughts': 'ចែករំលែកមតិរបស់អ្នក...',
      'submit_rating': 'បញ្ជូនការវាយតម្លៃ',
      'maybe_later': 'ទុកពេលក្រោយ',
      'anonymous_info':
          'មតិរបស់អ្នកនឹងត្រូវបានរក្សាការសម្ងាត់ និងប្រើសម្រាប់តែកែលម្អប៉ុណ្ណោះ',
      'thank_you_rate': 'អរគុណសម្រាប់ការវាយតម្លៃរបស់អ្នក!',

      //PrivacyPolicyScreen
      'privacy_policy_title': 'គោលការណ៍ឯកជនភាព',
      'sec_1_title': '១. សេចក្តីផ្តើម',
      'sec_1_body':
          'គោលការណ៍ឯកជនភាពនេះពន្យល់ពីរបៀបដែលយើងប្រមូល ប្រើប្រាស់ និងការពារព័ត៌មានរបស់អ្នកនៅពេលអ្នកប្រើប្រាស់កម្មវិធីនេះ។',
      'sec_2_title': '២. ព័ត៌មានដែលយើងប្រមូល',
      'sec_2_body':
          'យើងអាចប្រមូលព័ត៌មានដែលអ្នកបានផ្តល់ដូចជា ឈ្មោះ អ៊ីមែល លេខទូរស័ព្ទ ព័ត៌មានប្រវត្តិរូប និងទិន្នន័យប្រើប្រាស់ដើម្បីកែលម្អសេវាកម្ម។',
      'sec_3_title': '៣. របៀបដែលយើងប្រើប្រាស់ព័ត៌មានរបស់អ្នក',
      'sec_3_body':
          'យើងប្រើប្រាស់ព័ត៌មានរបស់អ្នកដើម្បីផ្តល់ និងកែលម្អមុខងារនានា កំណត់បទពិសោធន៍ផ្ទាល់ខ្លួនរបស់អ្នក ផ្ញើការជូនដំណឹងសំខាន់ៗ និងរក្សាសុវត្ថិភាព។',
      'sec_4_title': '៤. ការចែករំលែកទិន្នន័យ',
      'sec_4_body':
          'យើងមិនលក់ព័ត៌មានផ្ទាល់ខ្លួនរបស់អ្នកទេ។ យើងអាចចែករំលែកទិន្នន័យជាមួយដៃគូដែលទុកចិត្តបាន លុះត្រាតែចាំបាច់ដើម្បីដំណើរការកម្មវិធី ឬអនុលោមតាមតម្រូវការច្បាប់។',
      'sec_5_title': '៥. សុវត្ថិភាពទិន្នន័យ',
      'sec_5_body':
          'យើងប្រើប្រាស់វិធានការការពារសមស្របដើម្បីការពារព័ត៌មានរបស់អ្នក។ ទោះជាយ៉ាងណាក៏ដោយ គ្មានវិធីសាស្រ្តនៃការបញ្ជូន ឬការរក្សាទុកណាមួយដែលមានសុវត្ថិភាព ១០០% នោះទេ។',
      'sec_6_title': '៦. ជម្រើសរបស់អ្នក',
      'sec_6_body':
          'អ្នកអាចធ្វើបច្ចុប្បន្នភាពព័ត៌មានប្រវត្តិរូបរបស់អ្នកបានគ្រប់ពេល។ អ្នកក៏អាចទាក់ទងមកផ្នែកគាំទ្រប្រសិនបើអ្នកចង់ស្នើសុំចូលប្រើ ឬលុបទិន្នន័យរបស់អ្នក។',
      'sec_7_title': '៧. ការផ្លាស់ប្តូរគោលការណ៍នេះ',
      'sec_7_body':
          'យើងអាចធ្វើបច្ចុប្បន្នភាពគោលការណ៍នេះពីពេលមួយទៅពេលមួយ។ សូមពិនិត្យមើលវាឡើងវិញឱ្យបានទៀងទាត់សម្រាប់ការផ្លាស់ប្តូរនានា។',
      'sec_8_title': '៨. ទាក់ទងមកយើង',
      'sec_8_body':
          'ប្រសិនបើអ្នកមានសំណួរអំពីគោលការណ៍ឯកជនភាពនេះ សូមទាក់ទងមកយើងខ្ញុំតាមរយៈមជ្ឈមណ្ឌលជំនួយ។',

      // TermsOfServicesScreen
      'terms_title': 'លក្ខខណ្ឌសេវាកម្ម',
      'tos_1_title': '១. ការយល់ព្រមលើលក្ខខណ្ឌ',
      'tos_1_body':
          'តាមរយៈការចូលប្រើប្រាស់កម្មវិធីនេះ អ្នកយល់ព្រមចងភ្ជាប់ដោយលក្ខខណ្ឌសេវាកម្មទាំងនេះ។ ប្រសិនបើអ្នកមិនយល់ព្រមទេ សូមកុំប្រើប្រាស់កម្មវិធីនេះ។',
      'tos_2_title': '២. គណនី',
      'tos_2_body':
          'អ្នកមានការទទួលខុសត្រូវក្នុងការរក្សាសុវត្ថិភាពនៃព័ត៌មានសម្ងាត់គណនីរបស់អ្នក និងសម្រាប់រាល់សកម្មភាពទាំងអស់ក្រោមគណនីរបស់អ្នក។',
      'tos_3_title': '៣. មាតិកាអ្នកប្រើប្រាស់',
      'tos_3_body':
          'អ្នកនៅតែរក្សាភាពជាម្ចាស់នៃមាតិកាដែលអ្នកបានដាក់បញ្ចូល ប៉ុន្តែអ្នកផ្តល់ការអនុញ្ញាតឱ្យយើងដំណើរការវាដើម្បីផ្តល់ និងកែលម្អសេវាកម្ម។',
      'tos_4_title': '៤. សកម្មភាពហាមឃាត់',
      'tos_4_body':
          'អ្នកយល់ព្រមថាមិនប្រើប្រាស់កម្មវិធីខុសគោលដៅ រួមទាំងការប៉ុនប៉ងចូលប្រើប្រាស់ដោយគ្មានការអនុញ្ញាត ការចែកចាយមេរោគ ឬការបំពានច្បាប់ផ្សេងៗ។',
      'tos_5_title': '៥. ភាពអាចប្រើប្រាស់បាននៃសេវាកម្ម',
      'tos_5_body':
          'យើងអាចកែប្រែ ផ្អាក ឬបញ្ឈប់ផ្នែកណាមួយនៃសេវាកម្មនៅពេលណាក៏បាន។ យើងមិនទទួលខុសត្រូវចំពោះការរំខាន ឬការមិនអាចប្រើប្រាស់កម្មវិធីមួយរយៈនោះទេ។',
      'tos_6_title': '៦. ការកម្រិតនៃការទទួលខុសត្រូវ',
      'tos_6_body':
          'ក្នុងកម្រិតអតិបរមាដែលច្បាប់អនុញ្ញាត យើងមិនទទួលខុសត្រូវចំពោះការខូចខាតដោយប្រយោល ចៃដន្យ ឬផលវិបាកណាមួយឡើយ។',
      'tos_7_title': '៧. ការបញ្ឈប់ការប្រើប្រាស់',
      'tos_7_body':
          'យើងអាចផ្អាក ឬបញ្ឈប់ការចូលប្រើប្រាស់របស់អ្នក ប្រសិនបើអ្នកបំពានលក្ខខណ្ឌទាំងនេះ ឬប្រសិនបើតម្រូវដោយច្បាប់។',
      'tos_8_title': '៨. ការផ្លាស់ប្តូរលក្ខខណ្ឌ',
      'tos_8_body':
          'យើងអាចធ្វើបច្ចុប្បន្នភាពលក្ខខណ្ឌទាំងនេះពីពេលមួយទៅពេលមួយ។ ការបន្តប្រើប្រាស់កម្មវិធីរបស់អ្នកមានន័យថាអ្នកទទួលយកលក្ខខណ្ឌដែលបានកែប្រែថ្មី។',

      //DeactivateAccountScreen
      'deactivate_confirm': 'តើអ្នកពិតជាចង់បិទគណនីមែនទេ?',
      'deactivate_desc':
          'អ្នកនឹងបាត់បង់រាល់ព័ត៌មានប្រវត្តិរូបដែលបានបំពេញ និងរាល់ការដាក់ពាក្យការងារទាំងអស់របស់អ្នក។',
      'deactivate_btn': 'បិទគណនី',
      'app_sent': 'បានផ្ញើពាក្យរួចរាល់',
      'app_accepted': 'ពាក្យស្នើសុំត្រូវបានទទួលយក',
      'app_pending': 'កំពុងរង់ចាំពិនិត្យ',
      'app_rejected': 'ពាក្យស្នើសុំត្រូវបានបដិសេធ',
    },
  };
}
