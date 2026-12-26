import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/auth_model.dart';
import '../service/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final Rx<AuthRole> selectedRole = AuthRole.student.obs;

  final RxBool isLoading = false.obs;
  final RxBool isRegistrationRequired = false.obs;

  final RxnString errorMessage = RxnString();
  final Rxn<AuthModel> user = Rxn<AuthModel>();

  void selectRole(AuthRole role) {
    if (isLoading.value || isRegistrationRequired.value) return;

    selectedRole.value = role;
    errorMessage.value = null;
  }

  // --------------------------------------------------
  // GOOGLE LOGIN
  // --------------------------------------------------

  Future<void> signInWithGoogle() async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = null;

    try {
      final AuthModel? result =
      await _authService.signInWithGoogle(selectedRole.value);

      if (result == null) return;

      user.value = result;

      // Check whether profile already exists.
      final profile = await _authService.getUserProfile(result.uid);

      if (profile != null &&
          profile['is_profile_completed'] == true) {
        final savedRole = profile['role']?.toString();

        // Prevent switching an existing account to another role.
        if (savedRole != result.role.name) {
          await _authService.signOut();
          user.value = null;

          throw Exception(
            'This Google account is already registered as ${savedRole ?? 'another role'}. Please select the correct login type.',
          );
        }

        await _openDashboard(result.role);
      } else {
        // New user: show registration form.
        isRegistrationRequired.value = true;
      }
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  // --------------------------------------------------
  // COMPLETE REGISTRATION
  // --------------------------------------------------

  Future<void> completeRegistration(
      Map<String, dynamic> formData,
      ) async {
    if (isLoading.value) return;

    final currentUser = user.value;

    if (currentUser == null) {
      errorMessage.value = 'Please sign in with Google first.';
      return;
    }

    isLoading.value = true;
    errorMessage.value = null;

    try {
      await _authService.saveUserProfile(
        user: currentUser,
        formData: formData,
      );

      isRegistrationRequired.value = false;

      await _openDashboard(currentUser.role);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  // --------------------------------------------------
  // DASHBOARD NAVIGATION
  // --------------------------------------------------

  Future<void> _openDashboard(AuthRole role) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('auth_role', role.name);

    Get.offAllNamed(
      role == AuthRole.student ? '/student' : '/school',
    );
  }

  // --------------------------------------------------
  // BACK TO LOGIN
  // --------------------------------------------------

  Future<void> backToLogin() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      await _authService.signOut();

      user.value = null;
      isRegistrationRequired.value = false;
      errorMessage.value = null;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // --------------------------------------------------
  // LOGOUT
  // --------------------------------------------------

  Future<void> logout() async {
    try {
      await _authService.signOut();

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_role');

      user.value = null;
      isRegistrationRequired.value = false;

      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar('Logout Failed', e.toString());
    }
  }
}