import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:life_flow/app_links.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'admin_model.dart';

abstract class AdminController extends GetxController {
  fetchAdmins();
  addAdmin();
  updateAdmin(int id);
  deleteAdmin(int id);
  fetchHospitals();
  addHospital();
  updateHospital(int id);
  deleteHospital(int id);
}

class AdminControllerImp extends AdminController {
  final String baseUrl = ApiLinks.link;
  String token = '';

  List<AdminModel>    admins    = [];
  List<HospitalModel> hospitals = [];
  bool isLoading = false;

  // حقول المسؤول
  final firstNameController = TextEditingController();
  final lastNameController  = TextEditingController();
  final emailController     = TextEditingController();
  final passwordController  = TextEditingController();
  String selectedBloodType  = '';

  // حقول المستشفى
  final hospitalNameController     = TextEditingController();
  final hospitalLocationController = TextEditingController();
  final hospitalBagsController     = TextEditingController();
  String selectedHospitalBloodType = '';

  final bloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];

  @override
  void onInit() {
    super.onInit();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token') ?? '';
    fetchAdmins();
    fetchHospitals();
  }

  Map<String, String> get headers => {
    'Content-Type':  'application/json',
    'Accept':        'application/json',
    'Authorization': 'Bearer $token',
  };

  // ==================== المسؤولين ====================

  @override
  Future<void> fetchAdmins() async {
    isLoading = true;
    update();
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/admins'),
        headers: headers,
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        admins = (data['admins'] as List)
            .map((e) => AdminModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
    isLoading = false;
    update();
  }

  @override
  Future<void> addAdmin() async {
    if (selectedBloodType.isEmpty) {
      _showError('يرجى اختيار زمرة الدم');
      return;
    }
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/admins'),
        headers: headers,
        body: jsonEncode({
          'first_name': firstNameController.text.trim(),
          'last_name':  lastNameController.text.trim(),
          'email':      emailController.text.trim(),
          'blood_type': selectedBloodType,
          'password':   passwordController.text,
        }),
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 201) {
        _showSuccess('تم إضافة المسؤول بنجاح');
        _clearAdminFields();
        fetchAdmins();
        Get.back();
      } else {
        _showError(data['message'] ?? 'حدث خطأ');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
  }

  @override
  Future<void> updateAdmin(int id) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/admins/$id'),
        headers: headers,
        body: jsonEncode({
          'first_name': firstNameController.text.trim(),
          'last_name':  lastNameController.text.trim(),
          'email':      emailController.text.trim(),
          'blood_type': selectedBloodType,
          if (passwordController.text.isNotEmpty)
            'password': passwordController.text,
        }),
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        _showSuccess('تم تعديل المسؤول بنجاح');
        _clearAdminFields();
        fetchAdmins();
        Get.back();
      } else {
        _showError(data['message'] ?? 'حدث خطأ');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
  }

  @override
  Future<void> deleteAdmin(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/admins/$id'),
        headers: headers,
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        _showSuccess('تم حذف المسؤول بنجاح');
        fetchAdmins();
      } else {
        _showError(data['message'] ?? 'حدث خطأ');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
  }

  // ==================== المستشفيات ====================

  @override
  Future<void> fetchHospitals() async {
    isLoading = true;
    update();
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/hospitals'),
        headers: headers,
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        hospitals = (data['hospitals'] as List)
            .map((e) => HospitalModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
    isLoading = false;
    update();
  }

  @override
  Future<void> addHospital() async {
    if (selectedHospitalBloodType.isEmpty) {
      _showError('يرجى اختيار زمرة الدم');
      return;
    }
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/hospitals'),
        headers: headers,
        body: jsonEncode({
          'name':       hospitalNameController.text.trim(),
          'location':   hospitalLocationController.text.trim(),
          'blood_type': selectedHospitalBloodType,
          'bags_count': int.parse(hospitalBagsController.text.trim()),
        }),
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 201) {
        _showSuccess('تم إضافة المستشفى بنجاح');
        _clearHospitalFields();
        fetchHospitals();
        Get.back();
      } else {
        _showError(data['message'] ?? 'حدث خطأ');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
  }

  @override
  Future<void> updateHospital(int id) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/hospitals/$id'),
        headers: headers,
        body: jsonEncode({
          'name':       hospitalNameController.text.trim(),
          'location':   hospitalLocationController.text.trim(),
          'blood_type': selectedHospitalBloodType,
          'bags_count': int.parse(hospitalBagsController.text.trim()),
        }),
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        _showSuccess('تم تعديل المستشفى بنجاح');
        _clearHospitalFields();
        fetchHospitals();
        Get.back();
      } else {
        _showError(data['message'] ?? 'حدث خطأ');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
  }

  @override
  Future<void> deleteHospital(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/hospitals/$id'),
        headers: headers,
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        _showSuccess('تم حذف المستشفى بنجاح');
        fetchHospitals();
      } else {
        _showError(data['message'] ?? 'حدث خطأ');
      }
    } catch (e) {
      _showError('تعذر الاتصال بالسيرفر');
    }
  }

  // ==================== Helper ====================

  void _clearAdminFields() {
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    passwordController.clear();
    selectedBloodType = '';
    update();
  }

  void _clearHospitalFields() {
    hospitalNameController.clear();
    hospitalLocationController.clear();
    hospitalBagsController.clear();
    selectedHospitalBloodType = '';
    update();
  }

  void fillAdminFields(AdminModel admin) {
    firstNameController.text = admin.firstName;
    lastNameController.text  = admin.lastName;
    emailController.text     = admin.email;
    selectedBloodType        = admin.bloodType;
    update();
  }

  void fillHospitalFields(HospitalModel hospital) {
    hospitalNameController.text     = hospital.name;
    hospitalLocationController.text = hospital.location;
    hospitalBagsController.text     = hospital.bagsCount.toString();
    selectedHospitalBloodType       = hospital.bloodType;
    update();
  }

  void _showError(String message) {
    Get.snackbar(
      'خطأ', message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red.shade900,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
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
    );
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    hospitalNameController.dispose();
    hospitalLocationController.dispose();
    hospitalBagsController.dispose();
    super.onClose();
  }
}