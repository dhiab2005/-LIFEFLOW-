import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:life_flow/app_links.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'add_post_model.dart';

abstract class AddPostController extends GetxController {
  addPost();
}

class AddPostControllerImp extends AddPostController {
  final String baseUrl = ApiLinks.link;
  String token = '';

  final bodyController  = TextEditingController();
  final phoneController = TextEditingController();
  String? selectedType; // سيخزن 'donor' أو 'recipient'
  String? selectedBloodGroup;
  final List<String> bloodGroups = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token') ?? '';
  }

  Map<String, String> get headers => {
    'Content-Type':  'application/json',
    'Accept':        'application/json',
    'Authorization': 'Bearer $token',
  };

     @override
  Future<void> addPost() async {
    // 1. التحقق من أن المستخدم أدخل جميع البيانات واختار الفصيلة والنوع
    if (phoneController.text.isEmpty || 
        bodyController.text.isEmpty || 
        selectedType == null || 
        selectedBloodGroup == null) {
      _showError('يرجى ملء جميع الحقول واختيار النوع وفصيلة الدم');
      return;
    }

    isLoading = true;
    update(); // لتحديث الواجهة وإظهار مؤشر التحميل

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/posts'),
        headers: headers,
        body: jsonEncode({
          'phone': phoneController.text.trim(),
          'body':  bodyController.text.trim(),
          'type':  selectedType,        // إرسال نوع المنشور (متبرع/محتاج)
          'blood_group': selectedBloodGroup, // إرسال فصيلة الدم
        }),
      ).timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);

      if (response.statusCode == 201) {
        // تحويل البيانات القادمة من السيرفر إلى Model (تأكد أن السيرفر يعيد الحقول الجديدة)
        AddPostModel post = AddPostModel.fromJson(data['post']);
        
        _showSuccess('تم نشر المنشور بنجاح');
        
        // 2. تفريغ الحقول بعد النجاح لتهيئتها لمنشور جديد
        phoneController.clear();
        bodyController.clear();
        selectedType = null;
        selectedBloodGroup = null;
      } else {
        // إظهار رسالة الخطأ القادمة من Laravel (مثلاً أخطاء الـ Validation)
        _showError(data['message'] ?? 'حدث خطأ في البيانات');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر، تأكد من اتصالك بالشبكة');
    }

    isLoading = false;
    update(); // لتحديث الواجهة وإخفاء مؤشر التحميل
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