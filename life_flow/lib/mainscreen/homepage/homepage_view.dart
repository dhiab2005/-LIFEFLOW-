import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:life_flow/mainscreen/showpost/showposts_view.dart';
import 'homepage_controller.dart';
import 'homepage_model.dart';

class HomepageView extends StatelessWidget {
  const HomepageView({super.key});

  static const primaryColor = Color(0xFF1877F2);
  static const redColor = Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    final screenWidth  = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isDarkMode   = Theme.of(context).brightness == Brightness.dark;
    final borderColor  = isDarkMode ? Colors.white : Colors.black;
    HomepageControllerImp controller = Get.put(HomepageControllerImp());

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: GetBuilder<HomepageControllerImp>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return CustomScrollView(
            slivers: [
              // ==================== AppBar ====================
              SliverAppBar(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                elevation: 0,
                pinned: true,
                centerTitle: true,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.water_drop, color: redColor, size: 28),
                    const SizedBox(width: 8),
                    const Text(
                      'LIFEFLOW',
                      style: TextStyle(
                          color: redColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          letterSpacing: 2),
                    ),
                  ],
                ),
              ),

              // ==================== Hero Title ====================
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                  child: Center(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'hero_title1'.tr,
                            style: TextStyle(
                                fontSize: screenWidth * 0.09,
                                fontWeight: FontWeight.bold,
                                color: isDarkMode ? Colors.white : Colors.black),
                          ),
                          TextSpan(
                            text: 'hero_title2'.tr,
                            style: TextStyle(
                                fontSize: screenWidth * 0.09,
                                fontWeight: FontWeight.bold,
                                color: redColor),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // ==================== Hero Section ====================
              SliverToBoxAdapter(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: borderColor, width: 1),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4))
                    ],
                  ),
                  child: Text(
                   'hero_body'.tr,
                    style: TextStyle(
                        fontSize: screenWidth * 0.038,
                        color: Colors.grey,
                        height: 1.7),
                    textAlign: TextAlign.right,
                  ),
                ),
              ),

              // ==================== لماذا التبرع ====================
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Center(
                    child: Text(
                     'why_donate'.tr,
                      style: TextStyle(
                          fontSize: screenWidth * 0.09,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      _buildWhyCard(
                        screenWidth: screenWidth,
                        borderColor: borderColor,
                        icon: Icons.favorite,
                        title: 'save_lives'.tr,
                        body: 'save_lives_body'.tr,
                      ),
                      const SizedBox(height: 12),
                      _buildWhyCard(
                        screenWidth: screenWidth,
                        borderColor: borderColor,
                        icon: Icons.health_and_safety,
                        title: 'health'.tr,
                        body: 'health_body'.tr,
                      ),
                      const SizedBox(height: 12),
                      _buildWhyCard(
                        screenWidth: screenWidth,
                        borderColor: borderColor,
                        icon: Icons.volunteer_activism,
                        title: 'humanity'.tr,
                        body: 'humanity_body'.tr,
                      ),
                    ],
                  ),
                ),
              ),

              // ==================== إحصائيات التبرع ====================
               SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
                  child: Center(
                    child: Text(
                     'statistics'.tr,
                      style: TextStyle(
                          fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: SizedBox(
                  height: screenHeight * 0.24,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      _buildStatCard(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        borderColor: borderColor,
                        number: '29+',
                        label: 'donors'.tr,
                        color: const Color(0xFF5C6BC0),
                        progress: 0.7,
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        borderColor: borderColor,
                        number: '9+',
                        label: 'units'.tr,
                        color: const Color(0xFF26A69A),
                        progress: 0.4,
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        borderColor: borderColor,
                        number: '2+',
                        label: 'lives_saved'.tr,
                        color: const Color(0xFFFF9800),
                        progress: 0.2,
                      ),
                    ],
                  ),
                ),
              ),

              // ==================== مخطط الزمر ====================
               SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
                  child: Center(
                    child: Text(
                      'blood_chart'.tr,
                      style: TextStyle(
                          fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GetBuilder<HomepageControllerImp>(
                    builder: (controller) =>
                        _buildBloodChart(controller, screenWidth, borderColor),
                  ),
                ),
              ),

              // ==================== المستشفيات ====================
               SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
                  child: Center(
                    child: Text(
                      'hospitals'.tr,
                      style: TextStyle(
                          fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: controller.hospitals.isEmpty
                    ?  Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('no_hospitals'.tr,
                            style: TextStyle(color: Colors.grey)),
                      )
                    : SizedBox(
                        height: screenHeight * 0.18,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: controller.hospitals.length,
                          itemBuilder: (context, index) {
                            return _buildHospitalCard(
                                controller.hospitals[index],
                                screenWidth,
                                borderColor);
                          },
                        ),
                      ),
              ),

              // ==================== المنشورات ====================
               SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
                  child: Center(
                    child: Text(
                      'posts'.tr,
                      style: TextStyle(
                          fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: controller.posts.isEmpty
                    ?  Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('no_posts'.tr,
                            style: TextStyle(color: Colors.grey)),
                      )
                    : InkWell(
                        onTap: () => Get.to(() => const ShowPostsView()),
                        child: SizedBox(
                          height: screenHeight * 0.42,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: (controller.posts.length / 2).ceil(),
                            itemBuilder: (context, index) {
                              final first = controller.posts[index * 2];
                              final second =
                                  (index * 2 + 1) < controller.posts.length
                                      ? controller.posts[index * 2 + 1]
                                      : null;
                              return _buildPostGroup(
                                  first, second, screenWidth, screenHeight, borderColor);
                            },
                          ),
                        ),
                      ),
              ),

              // ==================== الأسئلة الشائعة ====================
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                  child: Center(
                    child: Text(
                      'faq'.tr,
                      style: TextStyle(
                          fontSize: screenWidth * 0.09,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  child: Column(
                    children: [
                      _buildFaqCard(
                        borderColor: borderColor,
                        question: 'faq1_q'.tr,
                        answer:
                            'faq1_a'.tr,
                      ),
                      const SizedBox(height: 8),
                      _buildFaqCard(
                        borderColor: borderColor,
                        question: 'faq2_q'.tr,
                        answer:
                            'faq2_a'.tr
                      ),
                      const SizedBox(height: 8),
                      _buildFaqCard(
                        borderColor: borderColor,
                        question: 'faq3_q'.tr,
                        answer:
                           'faq3_a'.tr,
                      ),
                      const SizedBox(height: 8),
                      _buildFaqCard(
                        borderColor: borderColor,
                        question: 'faq4_q'.tr,
                        answer:
                            'faq4_a'.tr,
                      ),
                      const SizedBox(height: 8),
                      _buildFaqCard(
                        borderColor: borderColor,
                        question:  'faq5_q'.tr,
                        answer:
                           'faq5_a'.tr,
                      ),
                    ],
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 20)),
            ],
          );
        },
      ),
    );
  }

  // ==================== مجموعة منشورين ====================

  Widget _buildPostGroup(
    PostHomeModel first,
    PostHomeModel? second,
    double screenWidth,
    double screenHeight,
    Color borderColor,
  ) {
    return Container(
      width: screenWidth * 0.72,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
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
        children: [
          Expanded(child: _buildPostCard(first, screenWidth)),
          if (second != null) ...[
            const Divider(height: 16),
            Expanded(child: _buildPostCard(second, screenWidth)),
          ],
        ],
      ),
    );
  }

  // ==================== المنشور ====================

  Widget _buildPostCard(PostHomeModel post, double screenWidth) {
    final isDonor = post.type == 'donor';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: redColor,
              child: Text(
                (post.user?['first_name'] ?? 'U')[0].toUpperCase(),
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${post.user?['first_name'] ?? ''} ${post.user?['last_name'] ?? ''}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: redColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          post.bloodGroup,
                          style: const TextStyle(
                              color: redColor,
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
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
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Text(
            post.body,
            style: const TextStyle(fontSize: 13),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(Icons.phone_outlined, color: Colors.grey, size: 16),
            const SizedBox(width: 4),
            Text(post.phone,
                style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ],
    );
  }

  // ==================== لماذا التبرع Card ====================

  Widget _buildWhyCard({
    required double screenWidth,
    required Color borderColor,
    required IconData icon,
    required String title,
    required String body,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Icon(icon, color: redColor, size: screenWidth * 0.07),
          const SizedBox(height: 8),
          Text(title,
              style: TextStyle(
                  fontSize: screenWidth * 0.042,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(body,
              style: TextStyle(
                  fontSize: screenWidth * 0.033,
                  color: Colors.grey,
                  height: 1.5),
              textAlign: TextAlign.right),
        ],
      ),
    );
  }

  // ==================== إحصائيات Card ====================

  Widget _buildStatCard({
    required double screenWidth,
    required double screenHeight,
    required Color borderColor,
    required String number,
    required String label,
    required Color color,
    required double progress,
  }) {
    return Container(
      width: screenWidth * 0.4,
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
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(number,
              style: TextStyle(
                  fontSize: screenWidth * 0.065,
                  fontWeight: FontWeight.bold,
                  color: redColor)),
          SizedBox(height: screenHeight * 0.006),
          Text(label,
              style: TextStyle(
                  fontSize: screenWidth * 0.028, color: Colors.grey),
              textAlign: TextAlign.center),
          SizedBox(height: screenHeight * 0.01),
          SizedBox(
            width: screenWidth * 0.17,
            height: screenWidth * 0.17,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 8,
              backgroundColor: color.withOpacity(0.15),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== المستشفى ====================

  Widget _buildHospitalCard(
      HospitalHomeModel hospital, double screenWidth, Color borderColor) {
    return Container(
      width: screenWidth * 0.55,
      margin: const EdgeInsets.only(right: 12),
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
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            children: [
              const Icon(Icons.local_hospital, color: redColor, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(hospital.name,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.035),
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  color: Colors.grey, size: 14),
              const SizedBox(width: 4),
              Expanded(
                child: Text(hospital.location,
                    style: TextStyle(
                        color: Colors.grey, fontSize: screenWidth * 0.03),
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: redColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(hospital.bloodType,
                    style: TextStyle(
                        color: redColor,
                        fontWeight: FontWeight.bold,
                        fontSize: screenWidth * 0.03)),
              ),
              const SizedBox(width: 8),
              Text('${hospital.bagsCount} ' + 'bags'.tr,
                  style: TextStyle(
                      color: Colors.grey, fontSize: screenWidth * 0.03)),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== الزمر ====================

  Widget _buildBloodChart(HomepageControllerImp controller, double screenWidth,
      Color borderColor) {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        children: [
          if (controller.selectedBlood.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
               'blood_type'.tr + controller.selectedBlood + ' ' + 'can_donate_to'.tr + (controller.bloodCompatibility[controller.selectedBlood]?.join(', ') ?? ''),
                style: TextStyle(
                    color: redColor,
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.033),
                textAlign: TextAlign.center,
              ),
            ),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: controller.bloodTypes.map((blood) {
              final isSelected = controller.selectedBlood == blood;
              final isCompatible = controller.isCompatible(blood);
              return GestureDetector(
                onTap: () => controller.selectBlood(blood),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: screenWidth * 0.15,
                  height: screenWidth * 0.15,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? redColor
                        : isCompatible
                            ? redColor.withOpacity(0.15)
                            : Colors.grey.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? redColor
                          : isCompatible
                              ? redColor
                              : Colors.grey.withOpacity(0.3),
                      width: isSelected || isCompatible ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.water_drop,
                          color: isSelected
                              ? Colors.white
                              : isCompatible
                                  ? redColor
                                  : Colors.grey,
                          size: screenWidth * 0.04),
                      Text(blood,
                          style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : isCompatible
                                      ? redColor
                                      : Colors.grey,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.03)),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ==================== الأسئلة الشائعة ====================

  Widget _buildFaqCard({
    required Color borderColor,
    required String question,
    required String answer,
  }) {
    return Container(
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
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
        title: Text(question,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            textAlign: TextAlign.right),
        iconColor: redColor,
        collapsedIconColor: Colors.grey,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(answer,
                style: const TextStyle(
                    color: Colors.grey, fontSize: 13, height: 1.6),
                textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}