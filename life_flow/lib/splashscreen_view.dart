import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  // دالة لبدء العداد الزمني وفحص الحالة
  startTimer() {
    var duration = const Duration(seconds: 3);
    return Timer(duration, checkLoginStatus);
  }

  // دالة التحقق من التوكن والرتبة
  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String? role = prefs.getString('role');

    if (token != null && token.isNotEmpty) {
      // إذا وجد توكن، نتحقق من الرتبة للتوجيه الصحيح
      if (role == 'admin') {
        Get.offAllNamed('/admin'); // تأكد من تعريف هذا المسار في AppPages
      } else {
        Get.offAllNamed('/main');  // تأكد من تعريف هذا المسار في AppPages
      }
    } else {
      // إذا لم يوجد توكن، نذهب لصفحة تسجيل الدخول
      Get.offAllNamed('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE53935),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'LIFEFLOW',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 20),
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}