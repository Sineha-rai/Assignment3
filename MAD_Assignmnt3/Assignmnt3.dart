import 'package:flutter/material.dart';

void main() {
  runApp(const AdaptiveProfileApp());
}

class AdaptiveProfileApp extends StatelessWidget {
  const AdaptiveProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Adaptive UI Design',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const UserProfileScreen(),
    );
  }
}

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Fixed
    final size = MediaQuery.of(context).size;
    final isWide = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text("User Dashboard"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide ? 40 : 20,
                  vertical: 20,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 500,
                  ),
                  child: ProfileCard(
                    maxWidth: constraints.maxWidth,
                    isCompact: !isWide,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final double maxWidth;
  final bool isCompact;

  const ProfileCard({
    super.key,
    required this.maxWidth,
    required this.isCompact,
  });

  @override
  Widget build(BuildContext context) {

    double avatarRadius =
        isCompact ? maxWidth * 0.15 : maxWidth * 0.20;

    double titleFont =
        isCompact ? 18 : 24;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        CircleAvatar(
          radius: avatarRadius,
          backgroundColor: Colors.indigo.shade100,
          child: Icon(
            Icons.account_circle,
            size: avatarRadius,
            color: Colors.indigo,
          ),
        ),

        const SizedBox(height: 25),

        ElevatedButton.icon(
          onPressed: () {
            debugPrint("Edit Profile Pressed");
          },

          icon: const Icon(Icons.edit),

          label: Text(
            "Update Profile Info",
            style: TextStyle(
              fontSize: titleFont * 0.7,
            ),
          ),

          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }
}