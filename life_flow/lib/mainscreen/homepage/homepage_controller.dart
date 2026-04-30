import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:life_flow/app_links.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'homepage_model.dart';

abstract class HomepageController extends GetxController {
  fetchHome();
}

class HomepageControllerImp extends HomepageController {
  final String baseUrl = ApiLinks.link;
  String token = '';

  List<HospitalHomeModel> hospitals      = [];
  List<PostHomeModel>     posts          = [];
  String                  selectedBlood  = '';
  bool                    isLoading      = false;

  // علاقات زمر الدم
  final Map<String, List<String>> bloodCompatibility = {
    'A+':  ['A+', 'AB+'],
    'A-':  ['A+', 'A-', 'AB+', 'AB-'],
    'B+':  ['B+', 'AB+'],
    'B-':  ['B+', 'B-', 'AB+', 'AB-'],
    'AB+': ['AB+'],
    'AB-': ['AB+', 'AB-'],
    'O+':  ['A+', 'B+', 'AB+', 'O+'],
    'O-':  ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'],
  };

  final List<String> bloodTypes = [
    'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
  ];

  @override
  void onInit() {
    super.onInit();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token') ?? '';
    fetchHome();
  }

  Map<String, String> get headers => {
    'Content-Type':  'application/json',
    'Accept':        'application/json',
    'Authorization': 'Bearer $token',
  };

  @override
  Future<void> fetchHome() async {
    isLoading = true;
    update();
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/home'),
        headers: headers,
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        hospitals = (data['hospitals'] as List)
            .map((e) => HospitalHomeModel.fromJson(e))
            .toList();
        posts = (data['posts'] as List)
            .map((e) => PostHomeModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      Get.snackbar(
        'خطأ', 'تعذر الاتصال بالسيرفر',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    }
    isLoading = false;
    update();
  }

  void selectBlood(String blood) {
    selectedBlood = selectedBlood == blood ? '' : blood;
    update();
  }

  bool isCompatible(String blood) {
    if (selectedBlood.isEmpty) return false;
    return bloodCompatibility[selectedBlood]?.contains(blood) ?? false;
  }
}