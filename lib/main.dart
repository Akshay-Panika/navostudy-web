import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/utils/app_binding.dart';
import 'core/utils/app_color.dart';
import 'features/main/screen/main_screen.dart';
import 'features/school/screen/school_dashboard_screen.dart';
import 'features/student/screen/student_dashboard_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final user = await FirebaseAuth.instance.authStateChanges().first;
  final prefs = await SharedPreferences.getInstance();
  final role = user == null ? null : prefs.getString('auth_role');

  runApp(MyApp(role: role));
}

class MyApp extends StatelessWidget {
  final String? role;

  const MyApp({super.key, this.role});

  Widget _home() {
    if (role == 'student') return const StudentDashboardScreen();
    if (role == 'school') return const SchoolDashboardScreen();
    return const MainScreen();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Navostudy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColor.primary,
          primary: AppColor.primary,
          secondary: AppColor.accent,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          surfaceTintColor: AppColor.surfaceTint,
          foregroundColor: AppColor.textIndigo,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.primaryDark,
            foregroundColor: AppColor.onPrimary,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColor.textIndigo,
          ),
        ),
      ),
      initialBinding: AppBinding(),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: _home, binding: AppBinding()),
        GetPage(
          name: '/login',
          page: () => const MainScreen(),
          binding: AppBinding(),
        ),
        GetPage(name: '/student', page: () => const StudentDashboardScreen()),
        GetPage(name: '/school', page: () => const SchoolDashboardScreen()),
      ],
      unknownRoute: GetPage(
        name: '/not-found',
        page: _home,
        binding: AppBinding(),
      ),
    );
  }
}