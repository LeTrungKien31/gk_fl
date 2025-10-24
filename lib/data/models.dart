class Rider {
  final int id;
  final String name;
  final String? phone;
  final String? avatarUrl;
  Rider({required this.id, required this.name, this.phone, this.avatarUrl});

  factory Rider.fromMap(Map<String, dynamic> m) => Rider(
    id: m['id'],
    name: m['name'],
    phone: m['phone'],
    avatarUrl: m['avatar_url'],
  );
}

class Address {
  final int id;
  final String line1;
  final String? line2;
  final String? city;
  final String? note;
  Address({
    required this.id,
    required this.line1,
    this.line2,
    this.city,
    this.note,
  });
  factory Address.fromMap(Map<String, dynamic> m) => Address(
    id: m['id'],
    line1: m['line1'],
    line2: m['line2'],
    city: m['city'],
    note: m['note'],
  );
}

class Order {
  final int id;
  final String? code;
  final String status;
  final int etaMin;
  final int etaMax;
  final int? riderId;
  final int? addressId;
  final String? restaurant;
  Order({
    required this.id,
    this.code,
    required this.status,
    required this.etaMin,
    required this.etaMax,
    this.riderId,
    this.addressId,
    this.restaurant,
  });

  factory Order.fromMap(Map<String, dynamic> m) => Order(
    id: m['id'],
    code: m['code'],
    status: m['status'],
    etaMin: m['eta_min'],
    etaMax: m['eta_max'],
    riderId: m['rider_id'],
    addressId: m['address_id'],
    restaurant: m['restaurant'],
  );
}

class OrderDetail {
  final Order order;
  final Rider? rider;
  final Address? address;
  OrderDetail({required this.order, this.rider, this.address});
}
