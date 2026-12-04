
import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        children: const [
          CustomInfo(
            description: 'Liked your post.',
            post: 'NU! LETS GO!',
            name: 'Ivy Joyce Maurat',
          ),
          Divider(),
          CustomInfo(
            description: 'Started following you.',
            post: 'You have a new follower.',
            name: 'Robrich Cunanan',
          ),
          Divider(),
          CustomInfo(
            description: 'Commented on your post.',
            post: 'Enjoying the day!',
            name: 'Rogine Elivera',
          ),
          Divider(),
        ],
      ),
    );
  }
}
