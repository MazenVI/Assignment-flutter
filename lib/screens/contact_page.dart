import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../widgets/app_page_scaffold.dart';
import '../widgets/page_heading.dart';
import '../widgets/section_card.dart';

/// Third page of the app: shows contact details and a way back home.
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return AppPageScaffold(
      title: 'Contact',
      currentIndex: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const PageHeading(
            icon: Icons.mail_rounded,
            title: 'Contact Page',
            subtitle: 'Here is how you can get in touch.',
          ),
          const SizedBox(height: 24),

          SectionCard(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            child: Column(
              children: <Widget>[
                _ContactTile(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: 'hello@example.com',
                ),
                Divider(height: 1, color: Colors.black.withValues(alpha: 0.06)),
                _ContactTile(
                  icon: Icons.phone_outlined,
                  label: 'Phone',
                  value: '+1 234 567 890',
                ),
                Divider(height: 1, color: Colors.black.withValues(alpha: 0.06)),
                _ContactTile(
                  icon: Icons.location_on_outlined,
                  label: 'Location',
                  value: 'Flutter Demo City',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'This page is part of a three-page navigation demo built with Flutter.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 28),

          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context)
                  .popUntil(ModalRoute.withName(AppRoutes.home));
            },
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 52),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: const Icon(Icons.home_rounded),
            label: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}

/// One row of contact information with a leading icon.
class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.primaryContainer,
        child: Icon(icon, color: theme.colorScheme.onPrimaryContainer),
      ),
      title: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      subtitle: Text(
        value,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
    );
  }
}
