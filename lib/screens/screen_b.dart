import 'package:flutter/material.dart';
import '../core/ayman_router_manager.dart';
import '../core/ayman_route_manager.dart';

class ScreenB extends StatelessWidget {
  final String message;
  const ScreenB({required this.message, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen B')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('وصلت رسالة: $message'),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () => AymanRouterManager.goReplaceNamed(AymanRouteManager.home), child: const Text('استبدال بالصفحة الرئيسية (pushReplacement)')),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: () => AymanRouterManager.back('رد من B'), child: const Text('الرجوع مع رد')),
          ],
        ),
      ),
    );
  }
}
