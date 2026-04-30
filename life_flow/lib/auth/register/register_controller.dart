import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:life_flow/app_links.dart';
import 'register_model.dart';

abstract class RegisterController extends GetxController {
  register();
  showPassword();
  showConfirmPassword();
}

class RegisterControllerImp extends RegisterController {
  late GlobalKey<FormState> formState;
  late TextEditingController firstName;
  late TextEditingController lastName;
  late TextEditingController email;
  late TextEditingController password;
  late TextEditingController confirmPassword;

  String selectedBloodType = '';
  bool isPasswordHidden = true;
  bool isConfirmHidden  = true;
  bool isLoading        = false;

  final bloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];

  @override
  void onInit() {
    super.onInit();
    formState      = GlobalKey<FormState>();
    firstName      = TextEditingController();
    lastName       = TextEditingController();
    email          = TextEditingController();
    password       = TextEditingController();
    confirmPassword = TextEditingController();
  }

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  @override
  showPassword() {
    isPasswordHidden = !isPasswordHidden;
    update();
  }

  @override
  showConfirmPassword() {
    isConfirmHidden = !isConfirmHidden;
    update();
  }

@override
Future<void> register() async {
  var formData = formState.currentState;
  if (!formData!.validate()) return;

  if (selectedBloodType.isEmpty) {
    _showError('يرجى اختيار زمرة الدم', Icons.bloodtype);
    return;
  }

  if (password.text != confirmPassword.text) {
    _showError('كلمة المرور غير متطابقة', Icons.lock);
    return;
  }

  isLoading = true;
  update();

  try {
    print("--- بدء عملية الاتصال بالسيرفر ---");
    
    final response = await http.post(
      Uri.parse('${ApiLinks.link}/register'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'first_name': firstName.text.trim(),
        'last_name': lastName.text.trim(),
        'email': email.text.trim(),
        'blood_type': selectedBloodType,
        'password': password.text,
        'password_confirmation': confirmPassword.text,
      }),
    ).timeout(const Duration(seconds: 15));

    print("حالة الرد (Status Code): ${response.statusCode}");
    print("محتوى الرد (Body): ${response.body}");

    // فحص إذا كان الرد فارغاً
    if (response.body.isEmpty) {
      print("خطأ: السيرفر أرسل ردًا فارغًا تمامًا");
      _showError('السيرفر لم يرسل بيانات', Icons.error);
      return;
    }

    final data = jsonDecode(response.body);

    // التحقق من النجاح (200 أو 201)
    if (response.statusCode == 201 || response.statusCode == 200) {
      print("تم التسجيل بنجاح في السيرفر.");

      try {
        // محاولة تحويل البيانات للمودل (هنا غالباً يحدث الخطأ الذي يمنع الانتقال)
        RegisterModel user = RegisterModel.fromJson(data);
        _showSuccess('تم إنشاء الحساب بنجاح', 'مرحباً ${user.firstName}!');
      } catch (modelError) {
        // إذا فشل المودل، نطبع الخطأ ولكن نكمل عملية الانتقال
        print("تنبيه: فشل تحويل البيانات لـ RegisterModel: $modelError");
        _showSuccess('تم إنشاء الحساب بنجاح', '');
      }

      print("جاري الانتقال إلى صفحة تسجيل الدخول...");
      Get.offAllNamed('/login');
      
    } else {
      // معالجة أخطاء الـ Validation من السيرفر (مثلاً الإيميل مكرر)
      print("فشل التسجيل - أخطاء من السيرفر");
      final errors = data['errors'];
      String message = data['message'] ?? 'حدث خطأ في البيانات';
      
      if (errors != null && errors is Map) {
        message = errors.values.first[0].toString();
      }
      _showError(message, Icons.error_outline);
    }

  } catch (e, stacktrace) {
    // طباعة الخطأ الكامل مع مكان حدوثه في الكود
    print("خطأ غير متوقع (Exception): $e");
    print("مكان الخطأ (StackTrace): $stacktrace");
    
    _showError('تعذر الاتصال بالسيرفر، تأكد من الشبكة', Icons.wifi_off);
  } finally {
    isLoading = false;
    update();
    print("--- انتهت العملية ---");
  }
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