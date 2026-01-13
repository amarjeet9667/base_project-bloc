import 'package:flutter/widgets.dart';

import 'package:flutter/widgets.dart';

/// Observes all navigation events happening in the app.
/// Useful for:
/// - Analytics tracking
/// - Logging
/// - Debugging navigation flow
/// - Authentication / security checks
class AppNavigationObserver extends NavigatorObserver {

  /// Helper method to log navigation changes
  /// `route`        → current route
  /// `previousRoute` → previous route in the stack
  void _log(
    String action,
    Route? route,
    Route? previousRoute,
  ) {
    debugPrint(
      'Action: $action | '
      'Current: ${route?.settings.name} | '
      'Previous: ${previousRoute?.settings.name}',
    );
  }

  /// Called when a new route is pushed onto the navigation stack
  /// Example:
  /// Navigator.push(...)
  @override
  void didPush(Route route, Route? previousRoute) {
    _log('PUSH', route, previousRoute);
    super.didPush(route, previousRoute);
  }

  /// Called when a route is popped from the navigation stack
  /// Example:
  /// Navigator.pop()
  @override
  void didPop(Route route, Route? previousRoute) {
    _log('POP', route, previousRoute);
    super.didPop(route, previousRoute);
  }

  /// Called when a route is removed from the stack without popping
  /// Example:
  /// Navigator.removeRoute(...)
  @override
  void didRemove(Route route, Route? previousRoute) {
    _log('REMOVE', route, previousRoute);
    super.didRemove(route, previousRoute);
  }

  /// Called when a route is replaced by another route
  /// Example:
  /// Navigator.pushReplacement(...)
  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    debugPrint(
      'Action: REPLACE | '
      'New: ${newRoute?.settings.name} | '
      'Old: ${oldRoute?.settings.name}',
    );
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }

  /// Called when the user starts a navigation gesture
  /// Typically used on iOS when swipe-back starts
  @override
  void didStartUserGesture(Route route, Route? previousRoute) {
    debugPrint(
      'Gesture started on route: ${route.settings.name}',
    );
    super.didStartUserGesture(route, previousRoute);
  }

  /// Called when the user stops a navigation gesture
  /// This happens when the swipe-back is completed or cancelled
  @override
  void didStopUserGesture() {
    debugPrint('Gesture stopped');
    super.didStopUserGesture();
  }
}


