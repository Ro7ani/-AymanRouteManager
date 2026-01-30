import 'package:flutter/material.dart';
import 'package:aymanroutemanager/models/product.dart';
import 'package:aymanroutemanager/screens/home_screen.dart';
import 'package:aymanroutemanager/screens/details_screen.dart';
import 'package:aymanroutemanager/screens/screen_a.dart';
import 'package:aymanroutemanager/screens/screen_b.dart';
import 'package:aymanroutemanager/screens/screen_c.dart';
import 'package:aymanroutemanager/screens/input_number_screen.dart';


class AymanRouteManager {
static const home = '/';
static const details = '/details';
static const screenA = '/screenA';
static const screenB = '/screenB';
static const screenC = '/screenC';
static const inputNumber = '/inputNumber';


static Route<dynamic>? generateRoute(RouteSettings settings) {
final args = settings.arguments;


switch (settings.name) {
case home:
return MaterialPageRoute(builder: (_) => const HomeScreen());
case details:
if (args is Product) return MaterialPageRoute(builder: (_) => DetailsScreen(product: args));
return _errorRoute('Invalid arguments for Details');
case screenA:
return MaterialPageRoute(builder: (_) => const ScreenA());
case screenB:
if (args is String) return MaterialPageRoute(builder: (_) => ScreenB(message: args));
return _errorRoute('ScreenB expects a String');
case screenC:
if (args is Map<String, dynamic>) return MaterialPageRoute(builder: (_) => ScreenC(data: args));
return _errorRoute('ScreenC expects a Map');
case inputNumber:
return MaterialPageRoute(builder: (_) => const InputNumberScreen());
default:
return _errorRoute('No route defined for \${settings.name}');
}
}


static Route<dynamic> _errorRoute(String message) {
return MaterialPageRoute(
builder: (_) => Scaffold(
appBar: AppBar(title: const Text('Error')),
body: Center(child: Text(message)),
),
);
}
}