import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_options.dart';          // file sinh ra bởi flutterfire configure
import 'view/order_page.dart';          // OrderPage(orderId: String)

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Nếu cần seed dữ liệu lần đầu:
  // await seedOnce();  // import hàm seedOnce() bạn đã tạo, rồi bỏ comment chạy 1 lần.

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        colorSchemeSeed: Colors.pink,
        scaffoldBackgroundColor: Colors.white,
        brightness: Brightness.light,
        splashFactory: InkSplash.splashFactory,
        textTheme: Theme.of(context)
            .textTheme
            .apply(bodyColor: Colors.black, displayColor: Colors.black),
      ),
      home: const _OrderLauncher(), // ← thay vì OrderPage()
    );
  }
}

/// Widget này lắng nghe đơn mới nhất trên Firestore và mở OrderPage với orderId.
class _OrderLauncher extends StatelessWidget {
  const _OrderLauncher({super.key});

  @override
  Widget build(BuildContext context) {
    final query = FirebaseFirestore.instance
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .limit(1)
        .snapshots();

    return StreamBuilder<QuerySnapshot>(
      stream: query,
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const _SplashLoading();
        }
        if (snap.hasError) {
          return Scaffold(
            body: Center(child: Text('Firestore error: ${snap.error}')),
          );
        }
        final docs = snap.data?.docs ?? [];
        if (docs.isEmpty) {
          return Scaffold(
            body: Center(
              child: Text(
                'Chưa có đơn hàng trong Firestore.\nHãy seed dữ liệu hoặc tạo order trước.',
                textAlign: TextAlign.center,
              ),
            ),
          );
        }
        final orderId = docs.first.id;
        // Mở trang hiển thị đơn
        return OrderPage(orderId: orderId);
      },
    );
  }
}

class _SplashLoading extends StatelessWidget {
  const _SplashLoading();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
