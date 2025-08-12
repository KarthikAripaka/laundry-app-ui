import 'package:flutter/material.dart';

class QuickActionsList extends StatelessWidget {
  const QuickActionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _actionTile(context, 'Track Your Booking', Icons.location_on, () {}),
        _actionTile(
            context, 'Add and change address', Icons.location_city, () {}),
        _actionTile(
            context, '24/7 Chat support', Icons.chat_bubble_outline, () {}),
        _actionTile(context, 'FAQs', Icons.help_outline, () {}),
      ],
    );
  }

  Widget _actionTile(
      BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: Colors.green),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
