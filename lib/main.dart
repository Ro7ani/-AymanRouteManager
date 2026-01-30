import 'package:flutter/material.dart';
import 'package:aymanroutemanager/core/ayman_router_manager.dart';
import 'package:aymanroutemanager/core/ayman_route_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Route Manager Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      navigatorKey: AymanRouterManager.navigatorKey,
      initialRoute: AymanRouteManager.home,
      onGenerateRoute: AymanRouteManager.generateRoute,
    );
  }
}
