import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'showposts_controller.dart';
import 'showposts_model.dart';

class ShowPostsView extends StatelessWidget {
  const ShowPostsView({super.key});

  static const redColor = Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDarkMode ? Colors.white : Colors.black;
    ShowPostsControllerImp controller = Get.put(ShowPostsControllerImp());

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title:  Text('posts'.tr,
            style: TextStyle(color: redColor, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: redColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: GetBuilder<ShowPostsControllerImp>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.posts.isEmpty) {
            return  Center(child: Text('no_posts'.tr));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.posts.length,
            itemBuilder: (context, index) {
              return _buildPostCard(
                  context, controller.posts[index], screenWidth, borderColor);
            },
          );
        },
      ),
    );
  }

  Widget _buildPostCard(BuildContext context, ShowPostModel post,
      double screenWidth, Color borderColor) {
    final isDonor = post.type == 'donor';
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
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
              CircleAvatar(
                radius: screenWidth * 0.05,
                backgroundColor: redColor,
                child: Text(
                  (post.user?['first_name'] ?? 'U')[0].toUpperCase(),
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.04),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${post.user?['first_name'] ?? ''} ${post.user?['last_name'] ?? ''}',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.038),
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
                            post.user?['blood_type'] ?? '',
                            style: TextStyle(
                                color: redColor,
                                fontSize: screenWidth * 0.028,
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
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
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
                      fontSize: screenWidth * 0.03,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: redColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  post.bloodGroup,
                  style: TextStyle(
                      color: redColor,
                      fontSize: screenWidth * 0.03,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(post.body,
              style: TextStyle(fontSize: screenWidth * 0.038)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.phone_outlined, color: Colors.grey, size: 16),
              const SizedBox(width: 4),
              Text(post.phone,
                  style: TextStyle(
                      color: Colors.grey, fontSize: screenWidth * 0.033)),
            ],
          ),
        ],
      ),
    );
  }
}