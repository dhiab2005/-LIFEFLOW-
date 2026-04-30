import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_flow/admin/admin_view.dart';
import 'package:life_flow/app_translations.dart';
import 'package:life_flow/auth/login/login_view.dart';
import 'package:life_flow/mainscreen/mainscreen.dart';
import 'package:life_flow/splashscreen_view.dart';
import 'auth/register/register_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LIFEFLOW',
      translations:    AppTranslations(),
      locale:          const Locale('ar', 'AR'),
      fallbackLocale:  const Locale('en', 'US'),
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
     initialRoute: '/splash',
     // أضف هذه المسارات في GetMaterialApp داخل main.dart
getPages: [
  GetPage(name: '/splash', page: () => const SplashView()),
  GetPage(name: '/register', page: () => const Register()),
  GetPage(name: '/login', page: () => const Login()),
  GetPage(name: '/admin', page: () => const AdminView()), // أضف هذا
  GetPage(name: '/main', page: () => const MainScreen()), // أضف هذا
],
    );
  }
}