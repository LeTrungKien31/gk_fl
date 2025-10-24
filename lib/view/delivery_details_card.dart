import 'package:flutter/material.dart';
import '../data/fs_repo.dart'; // chứa class Address

class DeliveryDetailsCard extends StatelessWidget {
  final Address? address;
  final String? from; // tên tham số là 'from' để khớp chỗ gọi
  const DeliveryDetailsCard({super.key, this.address, this.from});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: const Text('Delivery details'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (address != null) ...[
              Text(address!.line1),
              if ((address!.line2 ?? '').isNotEmpty) Text(address!.line2!),
              if ((address!.city ?? '').isNotEmpty) Text(address!.city!),
              if ((address!.note ?? '').isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    address!.note!,
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                ),
            ] else
              const Text('No address'),
            const SizedBox(height: 8),
            if ((from ?? '').isNotEmpty) Text('Delivered by $from'),
          ],
        ),
        trailing: TextButton(onPressed: () {}, child: const Text('Edit')),
      ),
    );
  }
}
