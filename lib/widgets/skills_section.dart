import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  final bool isWideScreen;

  const SkillsSection({
    super.key,
    required this.isWideScreen,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final skills = [
      {'name': 'Flutter', 'level': 0.4, 'icon': Icons.flutter_dash},
      {'name': 'React', 'level': 0.56, 'icon': Icons.api},
      {'name': 'Java', 'level': 0.85, 'icon': Icons.code},
      {'name': 'UI/UX Design', 'level': 0.6, 'icon': Icons.design_services},
      {'name': 'PostgreSQL', 'level': 0.75, 'icon': Icons.cloud},
      {'name': 'Git', 'level': 0.8, 'icon': Icons.source},
    ];

    return Card(
      child: Padding(
        padding: EdgeInsets.all(isWideScreen ? 20.0 : 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Skills',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: isWideScreen ? 22 : 20,
              ),
            ),
            const SizedBox(height: 16),
            ...skills.map((skill) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            skill['icon'] as IconData,
                            size: 20,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            skill['name'] as String,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: skill['level'] as double,
                          minHeight: 8,
                          backgroundColor: theme.colorScheme.surfaceVariant,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
