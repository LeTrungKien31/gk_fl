import 'package:flutter/material.dart';
import '../data/fs_repo.dart';
import 'contact_rider_card.dart';
import 'delivery_details_card.dart';

class OrderPage extends StatelessWidget {
  final String orderId;
  OrderPage({super.key, required this.orderId});

  final FSRepo _repo = FSRepo();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Order'),
        actions: [
          IconButton(
            tooltip: 'Mark delivering',
            icon: const Icon(Icons.delivery_dining),
            onPressed: () async {
              await _repo.updateOrderStatus(orderId, 'delivering');
              // ignore: use_build_context_synchronously
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Status → delivering')),
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<OrderDetail?>(
        stream: _repo.watchOrder(orderId),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final od = snap.data;
          if (od == null) return const Center(child: Text('Order not found'));

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _EtaHeader(etaMin: od.order.etaMin, etaMax: od.order.etaMax),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    od.order.status == 'assigned'
                        ? "We've got you a rider! They're heading to the restaurant"
                        : 'Status: ${od.order.status}',
                  ),
                ),
              ),
              SizedBox(height: 12),
              ContactRiderCard(rider: od.rider),
              SizedBox(height: 12),
              DeliveryDetailsCard(
                address: od.address,
                from: od.order.restaurant,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _EtaHeader extends StatelessWidget {
  final int etaMin, etaMax;
  const _EtaHeader({required this.etaMin, required this.etaMax});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Estimated time of delivery',
          style: Theme.of(context).textTheme.labelMedium,
        ),
        const SizedBox(height: 6),
        Text(
          '$etaMin - $etaMax mins',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        // đặt ảnh của bạn vào assets/images/bike.png
        // và khai báo assets trong pubspec.yaml nếu dùng
        Icon(Icons.pedal_bike, size: 120), // fallback nếu chưa có ảnh
      ],
    );
  }
}
