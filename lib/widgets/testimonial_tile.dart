import 'package:flutter/material.dart';

class TestimonialTile extends StatelessWidget {
  final String name;
  final String message;
  final int rating;
  const TestimonialTile(
      {super.key,
      required this.name,
      required this.message,
      required this.rating});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(children: [
          const CircleAvatar(radius: 20),
          const SizedBox(width: 12),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(message),
            ]),
          ),
          Column(children: [
            Row(
              children: List.generate(rating,
                  (i) => const Icon(Icons.star, size: 14, color: Colors.amber)),
            ),
            const SizedBox(height: 6),
            const Text('5.0', style: TextStyle(fontWeight: FontWeight.bold)),
          ])
        ]),
      ),
    );
  }
}
