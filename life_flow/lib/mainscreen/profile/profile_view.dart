import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'profile_controller.dart';
import 'profile_model.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  static const primaryColor = Color(0xFFE53935);
  static const redColor     = Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    final isDarkMode  = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDarkMode ? Colors.white : Colors.black;
    ProfileControllerImp controller = Get.put(ProfileControllerImp());

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title:  Text('profile'.tr,
            style: TextStyle(
                color: primaryColor, fontWeight: FontWeight.bold)),
        actions: [
          PopupMenuButton(
            icon: const Icon(Icons.menu, color: primaryColor),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Row(
                  children:  [
                    Icon(Icons.language, color: primaryColor),
                    SizedBox(width: 12),
                    Text('language'.tr),
                  ],
                ),
                onTap: () => _showLanguageDialog(),
              ),
              PopupMenuItem(
                child: GetBuilder<ProfileControllerImp>(
                  builder: (controller) => Row(
                    children: [
                      Icon(
                        controller.isDark
                            ? Icons.light_mode
                            : Icons.dark_mode,
                        color: primaryColor,
                      ),
                      const SizedBox(width: 12),
                      Text(controller.isDark
                          ? 'light_mode'.tr
                          : 'dark_mode'.tr),
                    ],
                  ),
                ),
                onTap: () =>
                    Get.find<ProfileControllerImp>().toggleTheme(),
              ),
              PopupMenuItem(
                child: Row(
                  children:  [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 12),
                    Text('logout'.tr,
                        style: TextStyle(color: Colors.red)),
                  ],
                ),
                onTap: () =>
                    Get.find<ProfileControllerImp>().logout(),
              ),
            ],
          ),
        ],
      ),
      body: GetBuilder<ProfileControllerImp>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.profile == null) {
            return  Center(child: Text('no_data'.tr));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildProfileCard(controller.profile!, borderColor),
              const SizedBox(height: 16),
               Text('posts'.tr,
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              controller.profile!.posts.isEmpty
                  ?  Center(child: Text('no_data'.tr))
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.profile!.posts.length,
                      itemBuilder: (context, index) {
                        final post = controller.profile!.posts[index];
                        return _buildPostCard(
                            controller, post, borderColor);
                      },
                    ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProfileCard(ProfileModel profile, Color borderColor) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: primaryColor,
            child: Text(
              profile.firstName[0].toUpperCase(),
              style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${profile.firstName} ${profile.lastName}',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(profile.email,
                    style: const TextStyle(
                        color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: redColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                   'blood_type_label'.tr + profile.bloodType,
                    style: const TextStyle(
                        color: redColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostCard(ProfileControllerImp controller,
      PostItemModel post, Color borderColor) {
    final isDonor = post.type == 'donor';
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isDonor
                      ? Colors.green.withOpacity(0.1)
                      : Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isDonor ? 'donor'.tr : 'recipient'.tr,
                  style: TextStyle(
                      color: isDonor ? Colors.green : Colors.orange,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: redColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  post.bloodGroup,
                  style: const TextStyle(
                      color: redColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.edit_outlined,
                    color: primaryColor, size: 20),
                onPressed: () {
                  controller.fillPostFields(post);
                  _showEditDialog(controller, post);
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline,
                    color: Colors.red, size: 20),
                onPressed: () =>
                    _showDeleteDialog(controller, post.id),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(post.body, style: const TextStyle(fontSize: 15)),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.phone_outlined,
                  color: Colors.grey, size: 14),
              const SizedBox(width: 4),
              Text(post.phone,
                  style: const TextStyle(
                      color: Colors.grey, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }

  void _showEditDialog(
      ProfileControllerImp controller, PostItemModel post) {
    // تعيين القيم الحالية
    controller.selectedType       = post.type;
    controller.selectedBloodGroup = post.bloodGroup;
    controller.update();

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        title:  Text('edit_post'.tr,
            style: TextStyle(color: primaryColor)),
        content: SingleChildScrollView(
          child: GetBuilder<ProfileControllerImp>(
            builder: (controller) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // رقم الهاتف
                TextField(
                  controller: controller.phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: _inputDecoration(
                      'phone'.tr, Icons.phone_outlined),
                ),
                const SizedBox(height: 12),

                // النص
                TextField(
                  controller: controller.bodyController,
                  maxLines: 4,
                  decoration: _inputDecoration(
                      'text'.tr, Icons.text_fields_outlined),
                ),
                const SizedBox(height: 12),

                // نوع المنشور
                DropdownButtonFormField<String>(
                  value: controller.selectedType,
                  decoration: _inputDecoration(
                      'type'.tr, Icons.category_outlined),
                  items:  [
                    DropdownMenuItem(
                        value: 'donor',
                        child: Text('donor'.tr)),
                    DropdownMenuItem(
                        value: 'recipient',
                        child: Text('recipient'.tr)),
                  ],
                  onChanged: (val) {
                    controller.selectedType = val ?? 'donor';
                    controller.update();
                  },
                ),
                const SizedBox(height: 12),

                // زمرة الدم
                DropdownButtonFormField<String>(
                  value: controller.selectedBloodGroup.isEmpty
                      ? null
                      : controller.selectedBloodGroup,
                  decoration: _inputDecoration(
                      'blood_type_label'.tr, Icons.bloodtype_outlined),
                  items: ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-']
                      .map((t) =>
                          DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (val) {
                    controller.selectedBloodGroup = val ?? '';
                    controller.update();
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child:  Text('cancel'.tr,
                style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => controller.updatePost(post.id),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            child:  Text('edit'.tr,
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(ProfileControllerImp controller, int id) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        title:  Text('confirm_delete'.tr),
        content:  Text('confirm_delete_msg'.tr),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child:  Text('cancel'.tr,
                style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              controller.deletePost(id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            child:  Text('delete'.tr,
                style: TextStyle(color: Colors.white)),
          ),
        ],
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
          borderSide:
              const BorderSide(color: primaryColor, width: 1.5)),
      labelStyle: const TextStyle(color: Colors.grey),
    );
  }

  void _showLanguageDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        title:  Text('choose_language'.tr,
            style: TextStyle(color: primaryColor)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading:
                  const Icon(Icons.language, color: primaryColor),
              title: const Text('العربية'),
              onTap: () {
                Get.updateLocale(const Locale('ar', 'AR'));
                Get.back();
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.language, color: primaryColor),
              title: const Text('English'),
              onTap: () {
                Get.updateLocale(const Locale('en', 'US'));
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}