import 'package:flutter/material.dart';

class ScreenNavigator {
  // Reusable Push Replacement
  static void navigateReplace(BuildContext context, String screen) {
    Navigator.pushReplacementNamed(context, screen);
  }

  // Reusable Standard Push
  static void navigateTo(BuildContext context, String screen) {
    Navigator.pushNamed(context, screen);
  }
}
