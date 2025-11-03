import 'package:flutter/material.dart';
import '../widgets/profile_header.dart';
import '../widgets/info_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/social_links_section.dart';

class ProfileScreen extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: onThemeToggle,
            tooltip: isDarkMode ? 'Light Mode' : 'Dark Mode',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(isWideScreen ? 24.0 : 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Profile Header
                ProfileHeader(isWideScreen: isWideScreen),

                SizedBox(height: isWideScreen ? 32 : 24),

                // Info Section
                InfoSection(isWideScreen: isWideScreen),

                SizedBox(height: isWideScreen ? 24 : 20),

                // Skills Section
                SkillsSection(isWideScreen: isWideScreen),

                SizedBox(height: isWideScreen ? 24 : 20),

                // Social Links Section
                SocialLinksSection(isWideScreen: isWideScreen),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
