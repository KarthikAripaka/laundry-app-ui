import 'package:flutter/material.dart';

class ServiceTile extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback? onTap;
  const ServiceTile(
      {super.key, required this.title, required this.iconPath, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 6)
              ],
            ),
            child: SizedBox(
              width: 42,
              height: 42,
              child: Image.asset(iconPath, fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) {
                return const Icon(Icons.local_laundry_service,
                    size: 28, color: Colors.blue);
              }),
            ),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
