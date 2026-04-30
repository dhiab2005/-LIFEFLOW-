import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_flow/auth/login/login_view.dart';
import 'register_controller.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  static const primaryColor = Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    RegisterControllerImp controller = Get.put(RegisterControllerImp());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title:  Text('register'.tr,
            style: TextStyle(
                color: primaryColor, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Form(
          key: controller.formState,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: _buildField(
                    controller: controller.firstName,
                    label: 'first_name'.tr,
                    icon: Icons.person_outline,
                    valid: (val) => val!.isEmpty ? 'required'.tr : null,
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: _buildField(
                    controller: controller.lastName,
                    label: 'last_name'.tr,
                    icon: Icons.person_outline,
                    valid: (val) => val!.isEmpty ? 'required'.tr : null,
                  )),
                ],
              ),
              const SizedBox(height: 16),

              _buildField(
                controller: controller.email,
                label: 'email'.tr,
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                valid: (val) => !val!.contains('@') ? 'invalid_email'.tr : null,
              ),
              const SizedBox(height: 16),

              GetBuilder<RegisterControllerImp>(
                builder: (controller) => DropdownButtonFormField<String>(
                  value: controller.selectedBloodType.isEmpty
                      ? null
                      : controller.selectedBloodType,
                  decoration: _inputDecoration('blood_group'.tr, Icons.bloodtype_outlined),
                  items: controller.bloodTypes
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (val) {
                    controller.selectedBloodType = val ?? '';
                    controller.update();
                  },
                ),
              ),
              const SizedBox(height: 16),

              GetBuilder<RegisterControllerImp>(
                builder: (controller) => TextFormField(
                  controller: controller.password,
                  obscureText: controller.isPasswordHidden,
                  textAlign: TextAlign.right,
                  validator: (val) => val!.length < 8 ? 'min_password'.tr : null,
                  decoration: _inputDecoration('password'.tr, Icons.lock_outline)
                      .copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(controller.isPasswordHidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                          color: Colors.grey),
                      onPressed: controller.showPassword,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              GetBuilder<RegisterControllerImp>(
                builder: (controller) => TextFormField(
                  controller: controller.confirmPassword,
                  obscureText: controller.isConfirmHidden,
                  textAlign: TextAlign.right,
                  validator: (val) => val!.isEmpty ? 'required'.tr : null,
                  decoration: _inputDecoration('confirm_password'.tr, Icons.lock_outline)
                      .copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(controller.isConfirmHidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                          color: Colors.grey),
                      onPressed: controller.showConfirmPassword,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              GetBuilder<RegisterControllerImp>(
                builder: (controller) => SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: controller.isLoading ? null : controller.register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: controller.isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2)
                        :  Text('create_account'.tr,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text('have_account'.tr,
                      style: TextStyle(color: Colors.grey)),
                  InkWell(
                    onTap: () {
                      Get.to(() => const Login());
                    },
                    child:  Text('login'.tr,
                        style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? valid,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      textAlign: TextAlign.right,
      validator: valid,
      decoration: _inputDecoration(label, icon),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: primaryColor),
      filled: true,
      fillColor: Colors.white,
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