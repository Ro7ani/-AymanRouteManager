import 'package:flutter/material.dart';
import '../core/ayman_router_manager.dart';

class ScreenA extends StatelessWidget {
  const ScreenA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen A')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('هذه Screen A (تمت بالـ push غير المسماة)'),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () => AymanRouterManager.back('من A'), child: const Text('الرجوع مع نتيجة')),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: () => AymanRouterManager.backTimes(10), child: const Text('العودة حتى الشاشة الرئيسية (popUntil)')),
          ],
        ),
      ),
    );
  }
}
