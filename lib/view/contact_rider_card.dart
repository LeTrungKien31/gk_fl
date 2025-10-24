import 'package:flutter/material.dart';
import '../data/fs_repo.dart'; // chứa class Rider

class ContactRiderCard extends StatelessWidget {
  final Rider? rider;
  const ContactRiderCard({super.key, this.rider});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: (rider?.avatarUrl != null)
              ? NetworkImage(rider!.avatarUrl!)
              : null,
          child: (rider?.avatarUrl == null) ? const Icon(Icons.person) : null,
        ),
        title: const Text('Contact your rider'),
        subtitle: Text(rider?.name ?? 'Unknown rider'),
        trailing: IconButton(
          icon: const Icon(Icons.chat_bubble_outline),
          onPressed: () {
            final phone = rider?.phone ?? '';
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(phone.isEmpty ? 'No phone' : 'Call $phone'),
              ),
            );
          },
        ),
      ),
    );
  }
}
