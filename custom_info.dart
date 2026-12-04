
import 'package:flutter/material.dart';

class CustomInfo extends StatelessWidget {
  final String description;
  final String post;
  final String name;

  const CustomInfo({
    super.key,
    required this.description,
    required this.post,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: Colors.blue,
        child: Icon(
          Icons.notifications,
          color: Colors.white,
        ),
      ),
      title: Text(
        name,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(description),
          const SizedBox(height: 4),
          Text(
            post,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
      trailing: const Icon(Icons.more_horiz),
    );
  }
}
