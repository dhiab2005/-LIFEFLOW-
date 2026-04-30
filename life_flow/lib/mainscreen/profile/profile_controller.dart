import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:life_flow/app_links.dart';
import 'package:life_flow/auth/login/login_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'profile_model.dart';

abstract class ProfileController extends GetxController {
  fetchProfile();
  deletePost(int id);
  updatePost(int id);
}

class ProfileControllerImp extends ProfileController {
  final String baseUrl = ApiLinks.link;
  String token = '';

  ProfileModel? profile;
  bool isLoading = false;
  bool isDark    = false;

  String selectedType       = 'donor';
  String selectedBloodGroup = '';

  final bodyController  = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token') ?? '';
    fetchProfile();
  }

  Map<String, String> get headers => {
    'Content-Type':  'application/json',
    'Accept':        'application/json',
    'Authorization': 'Bearer $token',
  };

  @override
  Future<void> fetchProfile() async {
    isLoading = true;
    update();
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/posts'),
        headers: headers,
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        profile = ProfileModel.fromJson(data);
      } else {
        _showError(data['message'] ?? 'حدث خطأ');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
    isLoading = false;
    update();
  }

  @override
  Future<void> updatePost(int id) async {
    if (phoneController.text.isEmpty || bodyController.text.isEmpty) {
      _showError('يرجى ملء جميع الحقول');
      return;
    }
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/posts/$id'),
        headers: headers,
        body: jsonEncode({
          'phone':       phoneController.text.trim(),
          'body':        bodyController.text.trim(),
          'type':        selectedType,
          'blood_group': selectedBloodGroup,
        }),
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        _showSuccess('تم تعديل المنشور بنجاح');
        phoneController.clear();
        bodyController.clear();
        selectedType       = 'donor';
        selectedBloodGroup = '';
        fetchProfile();
        Get.back();
      } else {
        _showError(data['message'] ?? 'حدث خطأ');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
  }

  @override
  Future<void> deletePost(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/posts/$id'),
        headers: headers,
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        _showSuccess('تم حذف المنشور بنجاح');
        fetchProfile();
      } else {
        _showError(data['message'] ?? 'حدث خطأ');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
  }

  void fillPostFields(PostItemModel post) {
    bodyController.text  = post.body;
    phoneController.text = post.phone;
    selectedType         = post.type;
    selectedBloodGroup   = post.bloodGroup;
    update();
  }

  void toggleTheme() {
    isDark = !isDark;
    Get.changeTheme(isDark ? ThemeData.dark() : ThemeData.light());
    update();
  }

  Future<void> logout() async {
    try {
      await http.post(
        Uri.parse('$baseUrl/logout'),
        headers: headers,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      Get.offAll(() => const Login());
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
  }

  void _showError(String message) {
    Get.snackbar(
      'خطأ', message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red.shade900,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      borderColor: Colors.red.shade300,
      borderWidth: 1,
    );
  }

  void _showSuccess(String message) {
    Get.snackbar(
      'نجح', message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green.shade100,
      colorText: Colors.green.shade900,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      borderColor: Colors.green.shade300,
      borderWidth: 1,
    );
  }

  @override
  void onClose() {
    bodyController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}