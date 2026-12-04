
import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String profileImage;
  final String currentUserImage;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.profileImage,
    required this.currentUserImage,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.hasImage,
    this.postImage,
  });

  Widget buildProfileImage(String path) {
    return ClipOval(
      child: Image.asset(
        path,
        width: 45,
        height: 45,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const CircleAvatar(
            radius: 22,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PROFILE INFORMATION
            Row(
              children: [
                buildProfileImage(profileImage),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        date,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),

            const SizedBox(height: 12),

            // POST CONTENT
            Text(
              postContent,
              style: const TextStyle(fontSize: 15),
            ),

            // POST IMAGE WITH FALLBACK
            if (hasImage && postImage != null) ...[
              const SizedBox(height: 12),
              Image.asset(
                postImage!,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 180,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 40,
                      ),
                    ),
                  );
                },
              ),
            ],

            const SizedBox(height: 12),
            const Divider(),

            // POST ACTIONS
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceAround,
              children: [
                Text('👍 $numOfLikes'),
                const Text('💬 Comment'),
                const Text('↗ Share'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
