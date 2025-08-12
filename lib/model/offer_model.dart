import 'package:flutter/material.dart';

class OfferModel {
  final String id;
  final String title;
  final String subtitle;
  final String price;
  final Gradient gradient;
  OfferModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.gradient,
  });
}

final List<OfferModel> defaultOffers = [
  OfferModel(
    id: 'o1',
    title: 'Laundry Wash',
    subtitle: '20% OFF',
    price: '₹199',
    gradient:
        const LinearGradient(colors: [Color(0xFF6EE7B7), Color(0xFF3B82F6)]),
  ),
  OfferModel(
    id: 'o2',
    title: 'Premium Fold',
    subtitle: '15% OFF',
    price: '₹249',
    gradient:
        const LinearGradient(colors: [Color(0xFFFDE68A), Color(0xFFF97316)]),
  ),
  OfferModel(
    id: 'o3',
    title: 'Dry Clean',
    subtitle: '25% OFF',
    price: '₹299',
    gradient:
        const LinearGradient(colors: [Color(0xFFFB7185), Color(0xFF8B5CF6)]),
  ),
];
