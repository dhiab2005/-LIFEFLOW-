import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_flow/mainscreen/addposts/add_post_controller.dart';

class AddPostView extends StatelessWidget {
  const AddPostView({super.key});

  // توحيد لون الهوية البصرية (الأحمر المستخدم في تطبيقك)
  static const redColor = Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    // جلب حالة الوضع الداكن ولون الحدود بناءً على ستايلك السابق
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDarkMode ? Colors.white : Colors.black;
    
    AddPostControllerImp controller = Get.put(AddPostControllerImp());

    return Scaffold(
      // الاعتماد على ثيم النظام بدلاً من Colors.white الثابتة
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title:  Text(
          'add_post'.tr,
          style: TextStyle(color: redColor, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: redColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                // استخدام لون الكارت من الثيم (أبيض في الفاتح، رمادي غامق في الداكن)
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderColor, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                children: [
                  // حقل الهاتف
                  TextField(
                    controller: controller.phoneController,
                    keyboardType: TextInputType.phone,
                    style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                    decoration: _inputDecoration(context, 'phone'.tr, Icons.phone_outlined),
                  ),
                  const SizedBox(height: 16),

                  // نوع المنشور
                  DropdownButtonFormField<String>(
                    value: controller.selectedType,
                    dropdownColor: Theme.of(context).cardColor,
                    style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                    decoration: _inputDecoration(context, 'type'.tr, Icons.category_outlined),
                    items:  [
                      DropdownMenuItem(value: 'donor', child: Text('donor'.tr)),
                      DropdownMenuItem(value: 'recipient', child: Text('recipient'.tr)),
                    ],
                    onChanged: (val) => controller.selectedType = val,
                  ),
                  const SizedBox(height: 16),

                  // فصيلة الدم
                  DropdownButtonFormField<String>(
                    value: controller.selectedBloodGroup,
                    dropdownColor: Theme.of(context).cardColor,
                    style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                    decoration: _inputDecoration(context, 'blood_group'.tr, Icons.bloodtype_outlined),
                    items: controller.bloodGroups.map((e) => 
                      DropdownMenuItem(value: e, child: Text(e))).toList(),
                    onChanged: (val) => controller.selectedBloodGroup = val,
                  ),
                  const SizedBox(height: 16),

                  // حقل النص (body)
                  TextField(
                    controller: controller.bodyController,
                    maxLines: 5,
                    style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                    decoration: _inputDecoration(context, 'text'.tr, Icons.text_fields_outlined),
                  ),
                  const SizedBox(height: 24),

                  // زر النشر
                  GetBuilder<AddPostControllerImp>(
                    builder: (controller) => SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: controller.isLoading ? null : controller.addPost,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: redColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: controller.isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              )
                            :  Text(
                                'publish'.tr,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة الـDecoration الموحدة التي تدعم الوضع الداكن
  InputDecoration _inputDecoration(BuildContext context, String label, IconData icon) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: redColor),
      filled: true,
      // استخدام لون تعبئة مناسب لكل وضع
      fillColor: isDarkMode ? Colors.grey[900] : const Color(0xFFF7F8FA),
      labelStyle: const TextStyle(color: Colors.grey),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: isDarkMode ? Colors.white24 : Colors.transparent,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: redColor, width: 1.5),
      ),
    );
  }
}