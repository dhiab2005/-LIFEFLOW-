import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:life_flow/admin/admin_view.dart';
import 'package:life_flow/app_links.dart';
import 'package:life_flow/mainscreen/mainscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_model.dart';

abstract class LoginController extends GetxController {
  login();
  showPassword();
}

class LoginControllerImp extends LoginController {
  late GlobalKey<FormState> formState;
  late TextEditingController email;
  late TextEditingController password;

  bool isPasswordHidden = true;
  bool isLoading        = false;

  @override
  void onInit() {
    super.onInit();
    formState = GlobalKey<FormState>();
    email     = TextEditingController();
    password  = TextEditingController();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  showPassword() {
    isPasswordHidden = !isPasswordHidden;
    update();
  }

  @override
  Future<void> login() async {
    var formData = formState.currentState;
    if (!formData!.validate()) return;

    isLoading = true;
    update();

    try {
      final response = await http.post(
        Uri.parse('${ApiLinks.link}/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept':       'application/json',
        },
        body: jsonEncode({
          'email':    email.text.trim(),
          'password': password.text,
        }),
      ).timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        LoginModel user = LoginModel.fromJson(data);

        // حفظ التوكن في SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', user.token);
        await prefs.setString('role',  user.role);
        await prefs.setInt('id',       user.id);
        await prefs.setString('first_name', user.firstName);
        await prefs.setString('last_name',  user.lastName);

        _showSuccess('تم تسجيل الدخول بنجاح', 'مرحباً ${user.firstName}!');

       // انتقل حسب الدور
if (user.role == 'admin') {
  Get.offAll(() => const AdminView());
} else {
  Get.offAll(() => const MainScreen());
}

      } else {
        final errors = data['errors'];
        String message = data['message'] ?? 'حدث خطأ';
        if (errors != null) message = (errors as Map).values.first[0];
        _showError(message, Icons.error_outline);
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر', Icons.wifi_off);
    }

    isLoading = false;
    update();
  }

  void _showError(String message, IconData icon) {
    Get.snackbar(
      'خطأ', message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red.shade900,
      icon: Icon(icon, color: Colors.red.shade700),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      borderColor: Colors.red.shade300,
      borderWidth: 1,
    );
  }

  void _showSuccess(String title, String message) {
    Get.snackbar(
      title, message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green.shade100,
      colorText: Colors.green.shade900,
      icon: Icon(Icons.check_circle, color: Colors.green.shade700),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      borderColor: Colors.green.shade300,
      borderWidth: 1,
    );
  }
}