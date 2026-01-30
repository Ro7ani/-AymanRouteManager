import 'package:flutter/material.dart';
import '../core/ayman_router_manager.dart';

class InputNumberScreen extends StatefulWidget {
  const InputNumberScreen({super.key});
  @override
  State<InputNumberScreen> createState() => _InputNumberScreenState();
}

class _InputNumberScreenState extends State<InputNumberScreen> {
  int? _value;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('أدخل رقماً وأعده (pop result)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Slider(value: (_value ?? 5).toDouble(), min: 0, max: 100, divisions: 100, label: '${_value ?? 5}', onChanged: (v) => setState(() => _value = v.toInt())),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: () => AymanRouterManager.back(_value ?? 0), child: const Text('أرجع الرقم')),
          ],
        ),
      ),
    );
  }
}
