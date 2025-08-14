import 'package:flutter/material.dart';

extension Navigation on BuildContext {
  Future<dynamic> pushNamed(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  Future<dynamic> pushReplacementNamed(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushReplacementNamed(routeName, arguments: arguments);
  }

  Future<dynamic> pushNamedAndRemoveUntil(String routeName, {Object? arguments, required RoutePredicate predicate}) {
    return Navigator.of(this).pushNamedAndRemoveUntil(routeName, predicate, arguments: arguments);
  }

  void pop() => Navigator.of(this).pop();
}

extension AppTheme on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}

extension EmptyStringExtension on String? {
  bool isNullOrEmpty() => this == null || this!.isEmpty;
}

extension NonEmptyStringExtension on String? {
  bool isNotNullOrEmpty() => this != null && this!.isNotEmpty;
}
