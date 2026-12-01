import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../widgets/app_page_scaffold.dart';
import '../widgets/page_heading.dart';
import '../widgets/section_card.dart';

/// Second page of the app: explains what the project demonstrates and
/// links to the Contact page.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return AppPageScaffold(
      title: 'About',
      currentIndex: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const PageHeading(
            icon: Icons.info_rounded,
            title: 'About Page',
            subtitle: 'A short description of this Flutter navigation demo.',
          ),
          const SizedBox(height: 24),

          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'What is this app?',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'This project is a small Flutter application built to practise '
                  'multi-page navigation. It uses named routes, shared layout '
                  'widgets and a custom Material 3 theme to keep the code clean '
                  'and easy to maintain.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.5,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Included in this project',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                const _BulletPoint(
                  icon: Icons.description_outlined,
                  text: 'Three pages: Home, About and Contact',
                ),
                const _BulletPoint(
                  icon: Icons.arrow_forward_rounded,
                  text: 'Home → About and About → Contact buttons',
                ),
                const _BulletPoint(
                  icon: Icons.navigation_rounded,
                  text: 'Bonus bottom navigation bar',
                ),
                const _BulletPoint(
                  icon: Icons.palette_outlined,
                  text: 'Bonus custom app theme',
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          FilledButton.icon(
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.contact),
            icon: const Icon(Icons.arrow_forward_rounded),
            label: const Text('Go to Contact'),
          ),
        ],
      ),
    );
  }
}

/// A single icon + text row used in the feature list.
class _BulletPoint extends StatelessWidget {
  const _BulletPoint({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
