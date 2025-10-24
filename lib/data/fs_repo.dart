import 'package:cloud_firestore/cloud_firestore.dart';

class Rider {
  final String id, name;
  final String? phone, avatarUrl;
  Rider({required this.id, required this.name, this.phone, this.avatarUrl});
  factory Rider.fromDoc(DocumentSnapshot d) {
    final m = d.data() as Map<String, dynamic>;
    return Rider(
      id: d.id,
      name: m['name'] ?? 'Rider',
      phone: m['phone'],
      avatarUrl: m['avatarUrl'],
    );
  }
}

class Address {
  final String id, line1;
  final String? line2, city, note;
  Address({
    required this.id,
    required this.line1,
    this.line2,
    this.city,
    this.note,
  });
  factory Address.fromDoc(DocumentSnapshot d) {
    final m = d.data() as Map<String, dynamic>;
    return Address(
      id: d.id,
      line1: m['line1'] ?? '',
      line2: m['line2'],
      city: m['city'],
      note: m['note'],
    );
  }
}

class Order {
  final String id, status;
  final String? code, riderId, addressId, restaurant;
  final int etaMin, etaMax;
  Order({
    required this.id,
    required this.status,
    required this.etaMin,
    required this.etaMax,
    this.code,
    this.riderId,
    this.addressId,
    this.restaurant,
  });

  factory Order.fromDoc(DocumentSnapshot d) {
    final m = d.data() as Map<String, dynamic>;
    return Order(
      id: d.id,
      code: m['code'],
      status: m['status'] ?? 'pending',
      etaMin: (m['etaMin'] ?? 0) as int,
      etaMax: (m['etaMax'] ?? 0) as int,
      riderId: m['riderId'],
      addressId: m['addressId'],
      restaurant: m['restaurant'],
    );
  }
}

class OrderDetail {
  final Order order;
  final Rider? rider;
  final Address? address;
  OrderDetail({required this.order, this.rider, this.address});
}

class FSRepo {
  final _db = FirebaseFirestore.instance;

  Stream<OrderDetail?> watchOrder(String orderId) async* {
    final orderRef = _db.collection('orders').doc(orderId);
    await for (final snap in orderRef.snapshots()) {
      if (!snap.exists) {
        yield null;
        continue;
      }
      final order = Order.fromDoc(snap);

      Rider? rider;
      if (order.riderId != null) {
        final r = await _db.collection('riders').doc(order.riderId).get();
        if (r.exists) rider = Rider.fromDoc(r);
      }

      Address? address;
      if (order.addressId != null) {
        final a = await _db.collection('addresses').doc(order.addressId).get();
        if (a.exists) address = Address.fromDoc(a);
      }

      yield OrderDetail(order: order, rider: rider, address: address);
    }
  }

  Future<void> updateOrderStatus(String orderId, String status) {
    return _db.collection('orders').doc(orderId).update({'status': status});
  }
}
