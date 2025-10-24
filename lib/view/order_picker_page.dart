import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'order_page.dart';

class OrderPickerPage extends StatelessWidget {
  const OrderPickerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final q = FirebaseFirestore.instance
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .limit(20)
        .snapshots();
    return Scaffold(
      appBar: AppBar(title: const Text('Chọn đơn')),
      body: StreamBuilder<QuerySnapshot>(
        stream: q,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snap.data!.docs;
          if (docs.isEmpty) return const Center(child: Text('Chưa có đơn'));
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (ctx, i) {
              final d = docs[i];
              final m = d.data() as Map<String, dynamic>;
              return ListTile(
                title: Text(m['code'] ?? d.id),
                subtitle: Text('Status: ${m['status']} • ETA: ${m['etaMin']}-${m['etaMax']}m'),
                onTap: () {
                  Navigator.push(context,
                    MaterialPageRoute(builder: (_) => OrderPage(orderId: d.id)));
                },
              );
            },
          );
        },
      ),
    );
  }
}
