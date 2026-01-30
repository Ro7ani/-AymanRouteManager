import 'package:flutter/material.dart';
import '../core/ayman_router_manager.dart';


class ScreenC extends StatelessWidget {
final Map<String, dynamic> data;
const ScreenC({required this.data, super.key});


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Screen C')),
body: Padding(
padding: const EdgeInsets.all(16.0),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('Data received: ${data.toString()}'),
const SizedBox(height: 12),
ElevatedButton(onPressed: () => AymanRouterManager.goAndRemoveUntil(const SizedBox.shrink()), child: const Text('اذهب إلى Home وامسح كل الشاشات (pushAndRemoveUntil)')),
],
),
),
);
}
}