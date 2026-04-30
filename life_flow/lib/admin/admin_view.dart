import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:life_flow/auth/login/login_view.dart';
import 'admin_controller.dart';
import 'admin_model.dart';

class AdminView extends StatelessWidget {
  const AdminView({super.key});

  static const primaryColor = Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    final isDarkMode  = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDarkMode ? Colors.white : Colors.black;
    AdminControllerImp controller = Get.put(AdminControllerImp());

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          centerTitle: true,
          title:  Text('control_panel'.tr,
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
                      Icon(Icons.logout, color: Colors.red),
                      SizedBox(width: 12),
                      Text('logout'.tr,
                          style: TextStyle(color: Colors.red)),
                    ],
                  ),
                  onTap: () => _logout(),
                ),
              ],
            ),
          ],
          bottom:  TabBar(
            labelColor: primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: primaryColor,
            tabs: [
              Tab(text: 'admins'.tr),
              Tab(text: 'hospitals'.tr),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildAdminsTab(controller, borderColor),
            _buildHospitalsTab(controller, borderColor),
          ],
        ),
      ),
    );
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAll(() => const Login());
  }

  Widget _buildAdminsTab(AdminControllerImp controller, Color borderColor) {
    return GetBuilder<AdminControllerImp>(
      builder: (controller) => controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () => _showAdminDialog(controller),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      icon: const Icon(Icons.add, color: Colors.white),
                      label:  Text('add_admin'.tr,
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: controller.admins.isEmpty
                      ?  Center(child: Text('no_admins'.tr))
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: controller.admins.length,
                          itemBuilder: (context, index) {
                            final admin = controller.admins[index];
                            return _buildAdminCard(
                                controller, admin, borderColor);
                          },
                        ),
                ),
              ],
            ),
    );
  }

  Widget _buildAdminCard(AdminControllerImp controller, AdminModel admin,
      Color borderColor) {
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
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: primaryColor.withOpacity(0.1),
            child: const Icon(Icons.person, color: primaryColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${admin.firstName} ${admin.lastName}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(admin.email,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
                Text('${'blood_group'.tr}: ${admin.bloodType}',
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: primaryColor),
            onPressed: () {
              controller.fillAdminFields(admin);
              _showAdminDialog(controller, admin: admin);
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () => _showDeleteDialog(
                onConfirm: () => controller.deleteAdmin(admin.id)),
          ),
        ],
      ),
    );
  }

  Widget _buildHospitalsTab(AdminControllerImp controller, Color borderColor) {
    return GetBuilder<AdminControllerImp>(
      builder: (controller) => controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () => _showHospitalDialog(controller),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      icon: const Icon(Icons.add, color: Colors.white),
                      label:  Text('add_hospital'.tr,
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: controller.hospitals.isEmpty
                      ?  Center(child: Text('no_hospitals'.tr))
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: controller.hospitals.length,
                          itemBuilder: (context, index) {
                            final hospital = controller.hospitals[index];
                            return _buildHospitalCard(
                                controller, hospital, borderColor);
                          },
                        ),
                ),
              ],
            ),
    );
  }

  Widget _buildHospitalCard(AdminControllerImp controller,
      HospitalModel hospital, Color borderColor) {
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
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.red.withOpacity(0.1),
            child: const Icon(Icons.local_hospital, color: Colors.red),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(hospital.name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(hospital.location,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
                Text(
                    'blood_group'.tr + ': ${hospital.bloodType} | ' + 'bags_count'.tr + ': ${hospital.bagsCount}',
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: primaryColor),
            onPressed: () {
              controller.fillHospitalFields(hospital);
              _showHospitalDialog(controller, hospital: hospital);
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () => _showDeleteDialog(
                onConfirm: () => controller.deleteHospital(hospital.id)),
          ),
        ],
      ),
    );
  }

  void _showAdminDialog(AdminControllerImp controller, {AdminModel? admin}) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(admin == null ? 'add_admin'.tr : 'edit_post'.tr,
            style: const TextStyle(color: primaryColor)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogField(controller.firstNameController, 'first_name'.tr,
                  Icons.person_outline),
              const SizedBox(height: 12),
              _dialogField(controller.lastNameController, 'last_name'.tr,
                  Icons.person_outline),
              const SizedBox(height: 12),
              _dialogField(controller.emailController, 'email'.tr,
                  Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 12),
              _dialogField(controller.passwordController, 'password'.tr,
                  Icons.lock_outline,
                  obscure: true),
              const SizedBox(height: 12),
              GetBuilder<AdminControllerImp>(
                builder: (controller) => DropdownButtonFormField<String>(
                  value: controller.selectedBloodType.isEmpty
                      ? null
                      : controller.selectedBloodType,
                  decoration:
                      _inputDecoration('blood_group'.tr, Icons.bloodtype_outlined),
                  items: controller.bloodTypes
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (val) {
                    controller.selectedBloodType = val ?? '';
                    controller.update();
                  },
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child:  Text('cancel'.tr, style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => admin == null
                ? controller.addAdmin()
                : controller.updateAdmin(admin.id),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            child: Text(admin == null ? 'add'.tr : 'edit'.tr,
                style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showHospitalDialog(AdminControllerImp controller,
      {HospitalModel? hospital}) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(hospital == null ? 'add_hospital'.tr : 'edit_hospital'.tr,
            style: const TextStyle(color: primaryColor)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogField(controller.hospitalNameController, 'hospital_name'.tr,
                  Icons.local_hospital_outlined),
              const SizedBox(height: 12),
              _dialogField(controller.hospitalLocationController, 'location'.tr,
                  Icons.location_on_outlined),
              const SizedBox(height: 12),
              _dialogField(controller.hospitalBagsController, 'bags_count'.tr,
                  Icons.bloodtype_outlined,
                  keyboardType: TextInputType.number),
              const SizedBox(height: 12),
              GetBuilder<AdminControllerImp>(
                builder: (controller) => DropdownButtonFormField<String>(
                  value: controller.selectedHospitalBloodType.isEmpty
                      ? null
                      : controller.selectedHospitalBloodType,
                  decoration:
                      _inputDecoration('blood_group'.tr, Icons.bloodtype_outlined),
                  items: controller.bloodTypes
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (val) {
                    controller.selectedHospitalBloodType = val ?? '';
                    controller.update();
                  },
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child:  Text('cancel'.tr, style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => hospital == null
                ? controller.addHospital()
                : controller.updateHospital(hospital.id),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            child: Text(hospital == null ? 'add'.tr : 'edit'.tr,
                style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog({required VoidCallback onConfirm}) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title:  Text('confirm_delete'.tr),
        content:  Text('confirm_delete_msg'.tr),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child:  Text('cancel'.tr, style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              onConfirm();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            child:  Text('delete'.tr, style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _dialogField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      decoration: _inputDecoration(label, icon),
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
    );
  }
}