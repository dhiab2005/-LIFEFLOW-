import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_flow/mainscreen/addposts/add_post_view.dart';
import 'package:life_flow/mainscreen/homepage/homepage_view.dart';
import 'package:life_flow/mainscreen/profile/profile_view.dart';
// استيراد الكنترولر لعمل التحديث
import 'package:life_flow/mainscreen/homepage/homepage_controller.dart'; 

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const HomepageView(),
    const AddPostView(),
    const ProfileView(),
  ];

  // دالة التعامل مع الضغط على الأزرار
  void _onItemTapped(int index) {
    // إذا ضغط على "الرئيسية" وهو موجود فيها فعلياً
    if (index == 0 && currentIndex == 0) {
      // نبحث عن الكنترولر وننفذ دالة جلب البيانات
      try {
        if (Get.isRegistered<HomepageControllerImp>()) {
          Get.find<HomepageControllerImp>().fetchHome();
        }
      } catch (e) {
        debugPrint("Update error: $e");
      }
    }

    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // تحديد الألوان بناءً على الوضع (فاتح/داكن)
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    // الأيقونة النشطة: أسود في الفاتح، أبيض في الداكن
    final Color selectedColor = isDarkMode ? Colors.white : Colors.black;

    // الأيقونة غير النشطة: 
    // في الداكن تبقى بيضاء تماماً كما كانت في كودك (255, 255, 255)
    // في الفاتح تصبح سوداء لكي يظهر التصميم "المفرغ"
    final Color unselectedColor = isDarkMode 
        ? const Color.fromARGB(255, 255, 255, 255) 
        : Colors.black;

    // خلفية الشريط: تتبع الثيم
    final Color barBackgroundColor = Theme.of(context).cardColor;

    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: _onItemTapped,
        selectedItemColor: selectedColor,
        unselectedItemColor: unselectedColor, // تم الربط هنا
        backgroundColor: barBackgroundColor,
        elevation: 10,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined), // ستظهر سوداء مفرغة في الفاتح
            activeIcon: Icon(Icons.home),    // ستظهر سوداء ممتلئة في الفاتح
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            activeIcon: Icon(Icons.add_circle),
            label: 'إضافة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'حسابي',
          ),
        ],
      ),
    );
  }
}