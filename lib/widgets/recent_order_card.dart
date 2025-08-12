import 'package:flutter/material.dart';

class RecentOrderCard extends StatelessWidget {
  final String orderId;
  final String pickupETA;
  final String washingETA;
  final String deliveryETA;
  final double progress;

  const RecentOrderCard({
    super.key,
    required this.orderId,
    required this.pickupETA,
    required this.washingETA,
    required this.deliveryETA,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Text('Order id: $orderId',
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const Spacer(),
              TextButton(onPressed: () {}, child: const Text('See details'))
            ]),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _stageItem(Icons.shopping_bag_outlined, pickupETA),
                _stageItem(Icons.local_laundry_service_outlined, washingETA),
                _stageItem(Icons.delivery_dining_outlined, deliveryETA),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _stageItem(IconData ic, String title) {
    return Column(
      children: [
        Icon(ic, size: 20),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
