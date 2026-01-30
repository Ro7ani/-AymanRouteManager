import 'package:flutter/material.dart';
import '../core/ayman_route_manager.dart';
import '../core/ayman_router_manager.dart';
import '../models/product.dart';
import 'screen_a.dart';
import 'input_number_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  List<Product> get sampleProducts => List.generate(5, (i) => Product(id: i + 1, name: 'منتج ${i + 1}', price: (i + 1) * 10.0));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الرئيسية - Route Manager')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('قائمة المنتجات (اضغط للذهاب إلى تفاصيل باستخدام pushNamed):', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: sampleProducts.length,
                itemBuilder: (ctx, idx) {
                  final p = sampleProducts[idx];
                  return Card(
                    child: ListTile(
                      title: Text(p.name),
                      subtitle: Text('السعر: ${p.price.toStringAsFixed(2)}'),
                      trailing: const Icon(Icons.arrow_forward),
                      onTap: () => AymanRouterManager.goNamed(AymanRouteManager.details, arguments: p),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton(onPressed: () => AymanRouterManager.go(const ScreenA()), child: const Text('فتح Screen A (push)')),
                ElevatedButton(onPressed: () => AymanRouterManager.goReplaceNamed(AymanRouteManager.screenB, arguments: 'تمّ الاستبدال من Home'), child: const Text('فتح Screen B (pushReplacement)')),
                ElevatedButton(onPressed: () => AymanRouterManager.goNamedAndRemoveUntil(AymanRouteManager.screenC, arguments: {'from': 'Home', 'time': DateTime.now().toString()}), child: const Text('فتح Screen C (pushNamedAndRemoveUntil)')),
                ElevatedButton(onPressed: () async {
                  final result = await AymanRouterManager.go<int>(const InputNumberScreen());
                  if (result != null) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('استلمنا نتيجة: $result')));
                }, child: const Text('فتح شاشة لإرجاع نتيجة (push -> pop with result)')),
                ElevatedButton(onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('حوار تجريبي'),
                      content: const Text('هل تريد الذهاب إلى Screen A من Dialog؟'),
                      actions: [
                        TextButton(onPressed: () => AymanRouterManager.back(), child: const Text('لا')),
                        TextButton(onPressed: () {
                          AymanRouterManager.back();
                          AymanRouterManager.go(const ScreenA());
                        }, child: const Text('نعم')),
                      ],
                    ),
                  );
                }, child: const Text('فتح Dialog ثم تنقّل')),
                ElevatedButton(onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (_) => SizedBox(
                      height: 180,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('BottomSheet تجريبي'),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () {
                                AymanRouterManager.back();
                                AymanRouterManager.goNamed(AymanRouteManager.screenB, arguments: 'من الـ BottomSheet');
                              },
                              child: const Text('اذهب إلى Screen B'),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                }, child: const Text('فتح BottomSheet ثم تنقّل')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
