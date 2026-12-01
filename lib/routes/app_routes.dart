/// All route names used by the app.
///
/// Using constants instead of raw strings avoids typos and makes it easy
/// to see every destination in one place.
abstract final class AppRoutes {
  static const String home = '/';
  static const String about = '/about';
  static const String contact = '/contact';

  /// Route order used by the bottom navigation bar.
  static const List<String> tabOrder = <String>[home, about, contact];
}
