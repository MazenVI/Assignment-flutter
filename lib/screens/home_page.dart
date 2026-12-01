import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../widgets/app_page_scaffold.dart';
import '../widgets/page_heading.dart';
import '../widgets/section_card.dart';

/// First page of the app: shows the app banner and links to the About page.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const String _bannerAsset = 'assets/images/home_banner.png';

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return AppPageScaffold(
      title: 'Home',
      currentIndex: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const PageHeading(
            icon: Icons.home_rounded,
            title: 'Home Page',
            subtitle:
                'Welcome! This is the starting point of the navigation demo.',
          ),
          const SizedBox(height: 24),

          // Image on the home page.
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                _bannerAsset,
                fit: BoxFit.cover,
                // Graceful fallback in case the asset cannot be loaded.
                errorBuilder:
                    (
                      BuildContext context,
                      Object error,
                      StackTrace? stackTrace,
                    ) {
                      return Container(
                        color: theme.colorScheme.primaryContainer,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 56,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      );
                    },
              ),
            ),
          ),
          const SizedBox(height: 24),

          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'A simple three-page Flutter app',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Move between Home, About and Contact using the buttons below '
                  'or the navigation bar at the bottom of the screen. Every page '
                  'has its own AppBar, title and icon.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.5,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 18),
                const Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: <Widget>[
                    _FeatureChip(
                      icon: Icons.swap_horiz_rounded,
                      label: 'Navigation',
                    ),
                    _FeatureChip(icon: Icons.image_rounded, label: 'Images'),
                    _FeatureChip(
                      icon: Icons.palette_rounded,
                      label: 'Custom theme',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          FilledButton.icon(
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.about),
            icon: const Icon(Icons.arrow_forward_rounded),
            label: const Text('Go to About'),
          ),
        ],
      ),
    );
  }
}

/// Small rounded label with an icon, used for the feature list.
class _FeatureChip extends StatelessWidget {
  const _FeatureChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 18, color: theme.colorScheme.onPrimaryContainer),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
