import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MyNavigator {
  static Future<T?> push<T extends Object?>(
    BuildContext context,
    Widget screen,
  ) async {
    return Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  static Future<T?> pushAndRemoveUntil<T extends Object?>(
    BuildContext context,
    Widget screen,
  ) async {
    return Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => screen),
      (route) => false,
    );
  }
}
