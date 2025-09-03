import 'package:checkpoint04_moda_rm98300_rm98157/screens/home/home_screen.dart';
import 'package:checkpoint04_moda_rm98300_rm98157/screens/select/select_screen.dart';
import 'package:flutter/material.dart';

class Routes {
  static const String home = '/';
  static const String select = '/select';
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case select:
        return MaterialPageRoute(builder: (_) => SelectScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: Text('Rota não encontrada!'))),
        );
    }
  }
}
