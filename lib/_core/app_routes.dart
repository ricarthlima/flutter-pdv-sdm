import 'package:flutter/material.dart';

import '../ui/home/home_screen.dart';
import '../ui/load/load_screen.dart';

class AppRoutes {
  static const String load = "load";
  static const String home = "home";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case load:
        return MaterialPageRoute(builder: (_) => LoadScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
