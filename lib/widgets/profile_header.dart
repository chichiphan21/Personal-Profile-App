import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  final bool isWideScreen;

  const ProfileHeader({
    super.key,
    required this.isWideScreen,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(isWideScreen ? 32.0 : 24.0),
        child: Column(
          children: [
            // Profile Picture with image
            CircleAvatar(
              radius: isWideScreen ? 70 : 50,
              child: ClipOval(
                child: Image.asset(
                  'assets/avt.png',
                  width: isWideScreen ? 180 : 160,
                  height: isWideScreen ? 180 : 160,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(height: isWideScreen ? 24 : 16),

            // Name
            Text(
              'Phan Thi Chi',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: isWideScreen ? 32 : 24,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // Title/Role
            Text(
              'Software Engineer',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontSize: isWideScreen ? 20 : 18,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),

            // Bio
            Text(
              'Passionate about creating beautiful and functional mobile applications. '
              'Always learning and exploring new technologies.',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: isWideScreen ? 16 : 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
