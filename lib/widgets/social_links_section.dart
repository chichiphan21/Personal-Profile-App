import 'package:flutter/material.dart';

class SocialLinksSection extends StatelessWidget {
  final bool isWideScreen;

  const SocialLinksSection({
    super.key,
    required this.isWideScreen,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final socialLinks = [
      {
        'name': 'GitHub',
        'username': 'chichiphan217',
        'icon': Icons.code,
        'color': isDarkMode ? Colors.white : Colors.black,
      },
      {
        'name': 'LinkedIn',
        'username': 'chichiphan217',
        'icon': Icons.work,
        'color': Colors.blue,
      },
      {
        'name': 'Portfolio',
        'username': 'chichiphan_portfolio.com',
        'icon': Icons.language,
        'color': Colors.purple,
      },
    ];

    return Card(
      child: Padding(
        padding: EdgeInsets.all(isWideScreen ? 20.0 : 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Connect With Me',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: isWideScreen ? 22 : 20,
              ),
            ),
            const SizedBox(height: 16),
            ...socialLinks.map((social) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          (social['color'] as Color).withOpacity(0.1),
                      child: Icon(
                        social['icon'] as IconData,
                        color: social['color'] as Color,
                      ),
                    ),
                    title: Text(
                      social['name'] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(social['username'] as String),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    onTap: () {
                      // Add your social link navigation here
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Opening ${social['name']}...'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
