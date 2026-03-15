import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:jobber_city_app/constants/pref_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helper/database_helper.dart';
import '../models/auth_model.dart';
import '../models/user_model.dart';
import '../routes/app_routes.dart';
import '../services/auth_service.dart';
import 'edit_profile_controller.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  final DbHelper _dbHelper = DbHelper.instance;

  var isLoading = false.obs;
  var authData = Rxn<AuthModel>();
  var profileData = Rxn<UserProfileModel>();

  @override
  void onInit() {
    super.onInit();
    _listenToGoogleAuth();
    _checkInitialSession();
    checkUserStatus(); // ឆែកមើលស្ថានភាព User ពេលបើក App ដំបូង
  }

  // ១. Listen ទៅកាន់ Google Sign-In Events
  void _listenToGoogleAuth() {
    _authService.authEvents.listen(
      (event) async {
        if (event is GoogleSignInAuthenticationEventSignIn) {
          final GoogleSignInAccount user = event.user;
          await _handleSocialAuth(user);
        }
      },
      onError: (error) {
        if (error is GoogleSignInException &&
            error.code == GoogleSignInExceptionCode.canceled) {
          return;
        }
        Get.snackbar("Google Auth Error", error.toString());
      },
    );
  }

  // ២. កែលម្អការរក្សាទុកទិន្នន័យពី Google
  Future<void> _handleSocialAuth(GoogleSignInAccount googleUser) async {
    isLoading.value = true;
    try {
      final existingUser = await _dbHelper.getFullUserData(googleUser.id);

      final auth = AuthModel(
        id: googleUser.id,
        email: googleUser.email,
        authType: 'google',
      );

      List<String> nameParts =
          googleUser.displayName?.split(' ') ?? ['Unknown', ''];
      String fName = nameParts.first;
      String lName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

      final profile = UserProfileModel(
        userId: googleUser.id,
        firstName: fName,
        lastName: lName,
        email: googleUser.email,
        photoUrl: googleUser.photoUrl,
      );

      await _dbHelper.insertUser(auth.toMap());
      await _dbHelper.insertProfile(profile.toMap());
      await _saveSession(auth.id);

      authData.value = auth;
      profileData.value = profile;

      if (existingUser == null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('${googleUser.id}_isSetupComplete', false);
      }

      checkUserStatus();
    } catch (e) {
      Get.snackbar("Database Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ៣. មុខងារចុះឈ្មោះ Local
  Future<void> registerLocal({
    required String fName,
    required String lName,
    required String email,
    required String password,
  }) async {
    isLoading.value = true;
    try {
      String uid = DateTime.now().millisecondsSinceEpoch.toString();

      final auth = AuthModel(
        id: uid,
        email: email,
        password: password,
        authType: 'local',
      );

      final profile = UserProfileModel(
        userId: uid,
        firstName: fName,
        lastName: lName,
        email: email,
      );

      await _dbHelper.insertUser(auth.toMap());
      await _dbHelper.insertProfile(profile.toMap());

      await _saveSession(uid);

      // ធានាថា State ត្រូវបាន Update ជាមួយ User ថ្មី!
      authData.value = auth;
      profileData.value = profile;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('${uid}_isSetupComplete', false);

      Get.offAllNamed(AppRoutes.ChooseJobScreen);
      Get.snackbar("Success", "Account created successfully!");
    } catch (e) {
      Get.snackbar("Registration Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ៤. មុខងារចូលប្រើប្រាស់ Local
  Future<void> loginLocal({
    required String email,
    required String password,
  }) async {
    isLoading.value = true;
    try {
      final userMap = await _dbHelper.loginLocal(email, password);
      if (userMap != null) {
        if (userMap['auth_type'] == 'google') {
          Get.snackbar(
            "Login Failed",
            "Please sign in with Google for this account.",
          );
          return;
        }

        final fullData = await _dbHelper.getFullUserData(userMap['id']);
        if (fullData != null) {
          authData.value = AuthModel.fromMap(fullData);
          profileData.value = UserProfileModel.fromMap(fullData);
          await _saveSession(userMap['id']);

          // មិនគួរកំណត់ SetupComplete ជា true ភ្លាមៗទេ គួរតែឆែកមើលសិន
          // ព្រោះ User អាចធ្លាប់ Login តែមិនទាន់ Setup ចប់
          checkUserStatus();
        }
      } else {
        Get.snackbar("Error", "Invalid email or password.");
      }
    } catch (e) {
      Get.snackbar("Login Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ៥. មុខងារពិនិត្យស្ថានភាព User (Routing Logic)
  Future<void> checkUserStatus() async {
    final prefs = await SharedPreferences.getInstance();

    // ក. ឆែក Onboarding
    bool isFirstTime = prefs.getBool(PrefKeys.isFirstTime) ?? true;
    if (isFirstTime) {
      Get.offAllNamed(AppRoutes.OnboardingScreen);
      return;
    }

    // ខ. ឆែក Login Session
    String? uid = prefs.getString(PrefKeys.sessionId);
    if (uid == null) {
      Get.offAllNamed(AppRoutes.LoginScreen);
      return;
    }
    String? jobType = prefs.getString('${uid}_job_type');
    if (jobType == null) {
      // បើមិនទាន់រើសទេ ត្រូវបញ្ជូនទៅ Choose Job Screen សិន
      Get.offAllNamed(
        AppRoutes.ChooseJobScreen,
      ); // ត្រូវប្រាកដថាអ្នកមាន Route នេះ
      return;
    }

    // គ. ឆែកស្ថានភាព Setup (ទីក្រុង និង ជំនាញ)
    bool isSetupComplete = prefs.getBool('${uid}_isSetupComplete') ?? false;

    if (!isSetupComplete) {
      // ទីនេះយើងបែងចែកតាម Job Type
      if (jobType == 'seeker') {
        Get.offAllNamed(AppRoutes.CityBlankScreen);
      } else if (jobType == 'recruiter') {
        // ប្រសិនបើ Recruiter មិនត្រូវការ Setup ទេ អាចឱ្យចូល Main តែម្ដង
        Get.offAllNamed(
          AppRoutes.employerMainScreen,
        ); // ដូរឈ្មោះ Route តាមកូដពិតរបស់អ្នក
      }
      return;
    }

    // ឃ. បើ Setup រួចរាល់ ទើបចូលទៅកាន់ MainScreen
    final fullData = await _dbHelper.getFullUserData(uid);
    if (fullData != null) {
      authData.value = AuthModel.fromMap(fullData);
      profileData.value = UserProfileModel.fromMap(fullData);
      if (jobType == 'seeker') {
        Get.offAllNamed(AppRoutes.MainScreen);
      } else {
        Get.offAllNamed(AppRoutes.employerMainScreen);
      }
    } else {
      Get.offAllNamed(AppRoutes.LoginScreen);
    }
  }

  Future<void> completeSetup() async {
    final prefs = await SharedPreferences.getInstance();
    String? uid = prefs.getString(PrefKeys.sessionId);

    if (uid != null) {
      // 🌟 ដូរ Key ទៅជាមានភ្ជាប់ UID
      await prefs.setBool('${uid}_isSetupComplete', true);

      // អ្នកក៏ត្រូវឆែក Job Type ទីនេះដែរ ដើម្បីដឹងថាត្រូវទៅ MainScreen ឬ EmployerMainScreen
      String? jobType = prefs.getString('${uid}_job_type');
      if (jobType == 'seeker') {
        Get.offAllNamed(AppRoutes.MainScreen);
      } else {
        Get.offAllNamed(AppRoutes.employerMainScreen);
      }
    }
  }

  // --- មុខងារជំនួយផ្សេងៗ (Helper Functions) ---

  Future<void> _saveSession(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(PrefKeys.sessionId, uid);
  }

  Future<void> _checkInitialSession() async {
    final prefs = await SharedPreferences.getInstance();
    String? uid = prefs.getString(PrefKeys.sessionId);
    if (uid != null) {
      final fullData = await _dbHelper.getFullUserData(uid);
      if (fullData != null) {
        authData.value = AuthModel.fromMap(fullData);
        profileData.value = UserProfileModel.fromMap(fullData);
      }
    }
  }

  Future<void> loginWithGoogle() async {
    isLoading.value = true;
    try {
      await _authService.signIn();
    } catch (e) {
      debugPrint("Login With Google Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await _authService.signOut();
      final prefs = await SharedPreferences.getInstance();

      // លុប Session ID
      await prefs.remove(PrefKeys.sessionId);

      // លុប State របស់ User ចាស់ចេញពី Controller
      authData.value = null;
      profileData.value = null;

      // លុប EditProfileController ចេញពី Memory ប្រសិនបើមាន ដើម្បីការពារការជាប់ទិន្នន័យចាស់
      Get.delete<EditProfileController>(force: true);

      Get.offAllNamed(AppRoutes.LoginScreen);
    } catch (e) {
      Get.snackbar("Logout Error", e.toString());
    }
  }

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefKeys.isFirstTime, false);
    Get.offAllNamed(AppRoutes.LoginScreen);
  }
}
