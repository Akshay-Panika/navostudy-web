import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/auth_model.dart';
import '../service/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final Rx<AuthRole> selectedRole = AuthRole.student.obs;
  final RxBool isLoading = false.obs;
  final RxnString errorMessage = RxnString();
  final Rxn<AuthModel> user = Rxn<AuthModel>();

  void selectRole(AuthRole role) {
    selectedRole.value = role;
    errorMessage.value = null;
  }

  Future<void> signInWithGoogle() async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = null;

    try {
      final AuthModel? result =
      await _authService.signInWithGoogle(selectedRole.value);

      if (result == null) return;

      user.value = result;

      // Role save, taaki app dobara khulne par sahi dashboard aaye.
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_role', result.role.name);

      Get.offAllNamed(
          result.role == AuthRole.student ? '/student' : '/school');
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await _authService.signOut();

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_role');

      user.value = null;

      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar('Logout Failed', e.toString());
    }
  }
}