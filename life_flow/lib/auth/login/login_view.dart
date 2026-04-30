import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_flow/auth/register/register_view.dart';
import 'login_controller.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  static const primaryColor = Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.put(LoginControllerImp());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Form(
            key: controller.formState,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                // Logo
                const Text(
                  'LIFEFLOW',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
               Text(
               'login'.tr, // تم استبدال النص بالرمز وإضافة .tr
                style: const TextStyle(fontSize: 16, color: Colors.grey),
                 ),
                const SizedBox(height: 40),

                // Card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.black, width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // البريد
                      TextFormField(
                        controller: controller.email,
                        keyboardType: TextInputType.emailAddress,
                        textAlign: TextAlign.right,
                        validator: (val) =>
                            !val!.contains('@') ? 'invalid_email'.tr : null,
                        decoration: _inputDecoration(
                           'email'.tr, Icons.email_outlined),
                      ),
                      const SizedBox(height: 16),

                      // كلمة المرور
                      GetBuilder<LoginControllerImp>(
                        builder: (controller) => TextFormField(
                          controller: controller.password,
                          obscureText: controller.isPasswordHidden,
                          textAlign: TextAlign.right,
                          validator: (val) =>
                              val!.length < 8 ? 'min_password'.tr : null,
                          decoration: _inputDecoration(
                                  'password'.tr, Icons.lock_outline)
                              .copyWith(
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.isPasswordHidden
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: Colors.grey,
                              ),
                              onPressed: controller.showPassword,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // زر تسجيل الدخول
                      GetBuilder<LoginControllerImp>(
                        builder: (controller) => SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: controller.isLoading
                                ? null
                                : controller.login,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              elevation: 0,
                            ),
                            child: controller.isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2)
                                :  Text(
                                    'login'.tr,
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
                const SizedBox(height: 20),

                // رابط إنشاء حساب
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Text('no_account'.tr,
                        style: TextStyle(color: Colors.grey)),
                    InkWell(
                      onTap: () {
                        Get.to(() => const Register());
                      },
                      child:  Text(
                        'register'.tr,
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: primaryColor),
      filled: true,
      fillColor: const Color(0xFFF7F8FA),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 1.5)),
      labelStyle: const TextStyle(color: Colors.grey),
      floatingLabelStyle: const TextStyle(color: primaryColor),
    );
  }
}