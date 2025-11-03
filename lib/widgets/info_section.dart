import 'package:flutter/material.dart';

class InfoSection extends StatelessWidget {
  final bool isWideScreen;

  const InfoSection({
    super.key,
    required this.isWideScreen,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(isWideScreen ? 20.0 : 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personal Information',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: isWideScreen ? 22 : 20,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: Icon(
                Icons.email_outlined,
                color: theme.colorScheme.primary,
              ),
              title: const Text('Email'),
              subtitle: const Text('chipt.22git@vku.udn.vn'),
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            ListTile(
              leading: Icon(
                Icons.phone_outlined,
                color: theme.colorScheme.primary,
              ),
              title: const Text('Phone'),
              subtitle: const Text('0708366950'),
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            ListTile(
              leading: Icon(
                Icons.location_on_outlined,
                color: theme.colorScheme.primary,
              ),
              title: const Text('Location'),
              subtitle: const Text('Đà Nẵng, Vietnam'),
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            ListTile(
              leading: Icon(
                Icons.work_outline,
                color: theme.colorScheme.primary,
              ),
              title: const Text('Experience'),
              subtitle: const Text('6+ months in mobile development'),
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            ),
          ],
        ),
      ),
    );
  }
}
