import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:life_flow/app_links.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'showposts_model.dart';

abstract class ShowPostsController extends GetxController {
  fetchPosts();
}

class ShowPostsControllerImp extends ShowPostsController {
  final String baseUrl = ApiLinks.link;
  String token = '';

  List<ShowPostModel> posts     = [];
  bool                isLoading = false;

  @override
  void onInit() {
    super.onInit();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token') ?? '';
    fetchPosts();
  }

  Map<String, String> get headers => {
    'Content-Type':  'application/json',
    'Accept':        'application/json',
    'Authorization': 'Bearer $token',
  };

  @override
  Future<void> fetchPosts() async {
    isLoading = true;
    update();
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/home'),
        headers: headers,
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        posts = (data['posts'] as List)
            .map((e) => ShowPostModel.fromJson(e))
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
}