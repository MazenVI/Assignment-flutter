import 'package:flutter/material.dart';

import '../routes/app_routes.dart';

/// Shared page layout used by every screen.
///
/// Provides the [Scaffold], the [AppBar], a centered/responsive content
/// area, and the bonus [BottomNavigationBar]. Pages only supply their title,
/// their position in the bottom bar, and their body.
class AppPageScaffold extends StatelessWidget {
  const AppPageScaffold({
    super.key,
    required this.title,
    required this.currentIndex,
    required this.child,
  });

  /// Text shown in the [AppBar].
  final String title;

  /// Index of this page inside [AppRoutes.tabOrder].
  final int currentIndex;

  /// Page content.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
              child: child,
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (int index) => _openTab(context, index),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline_rounded),
            activeIcon: Icon(Icons.info_rounded),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mail_outline_rounded),
            activeIcon: Icon(Icons.mail_rounded),
            label: 'Contact',
          ),
        ],
      ),
    );
  }

  /// Handles a tap on the bottom navigation bar.
  ///
  /// Home is always kept as the first route so the back button behaves
  /// predictably, while the selected page is pushed on top of it.
  void _openTab(BuildContext context, int index) {
    if (index == currentIndex) {
      return;
    }

    final NavigatorState navigator = Navigator.of(context);

    if (index == 0) {
      navigator.popUntil(ModalRoute.withName(AppRoutes.home));
      return;
    }

    navigator.pushNamedAndRemoveUntil(
      AppRoutes.tabOrder[index],
      ModalRoute.withName(AppRoutes.home),
    );
  }
}
