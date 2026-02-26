import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class MatchesScreen extends StatelessWidget {
  final AppController controller = Get.find();

  MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Matches"),
        backgroundColor: Colors.pink,
      ),
      body: Obx(() {
        if (controller.matches.isEmpty) {
          return const Center(
            child: Text(
              "No tienes matches aún",
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.matches.length,
          itemBuilder: (context, index) {
            final profile = controller.matches[index];

            return ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(profile.imageUrl),
              ),
              title: Text(
                profile.name,
                style: const TextStyle(color: Colors.white),
              ),
            );
          },
        );
      }),
    );
  }
}