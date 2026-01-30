import 'package:flutter/material.dart';
import '../core/ayman_router_manager.dart';
import '../models/product.dart';
import '../core/ayman_route_manager.dart';

class DetailsScreen extends StatelessWidget {
  final Product product;
  const DetailsScreen({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تفاصيل: ${product.name}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'اسم المنتج: ${product.name}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text('المعرّف: ${product.id}'),
            const SizedBox(height: 8),
            Text('السعر: ${product.price.toStringAsFixed(2)} ريال'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => AymanRouterManager.back(context),
              child: const Text('الرجوع'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => AymanRouterManager.goNamed(
                AymanRouteManager.screenB,
                arguments: 'المنتج: ${product.name}',
              ),
              child: const Text('اذهب إلى Screen B مع رسالة'),
            ),
          ],
        ),
      ),
    );
  }
}
