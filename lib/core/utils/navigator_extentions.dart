import 'package:flutter/material.dart';

extension NavigationContext on BuildContext {

  // Push normal
  Future<T?> pushNamed<T extends Object?>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  // PushReplacement
  Future<T?> pushReplacementNamed<T extends Object?, TO extends Object?>(
      String routeName, {TO? result, Object? arguments}) {
    return Navigator.of(this)
        .pushReplacementNamed<T, TO>(routeName, result: result, arguments: arguments);
  }

  // PushAndRemoveUntil
  Future<T?> pushNamedAndRemoveUntil<T extends Object?>(
      String routeName, bool Function(Route<dynamic>) predicate,
      {Object? arguments}) {
    return Navigator.of(this).pushNamedAndRemoveUntil(
        routeName, predicate,
        arguments: arguments);
  }

  // Pop
  void pop<T extends Object?>([T? result]) {
    Navigator.of(this).pop(result);
  }
}
