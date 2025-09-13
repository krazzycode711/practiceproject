import 'package:flutter/material.dart';

class PageNavigationService{
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future pushNamed(String routeName, {Object? args}) async =>
      navigatorKey.currentState!.pushNamed(
        routeName,
        arguments: args,
      );
}