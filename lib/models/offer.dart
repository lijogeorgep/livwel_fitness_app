import 'package:flutter/material.dart';

class Offer {
  final String id;
  final String title;
  final String description;
  final String discountLabel; // e.g. "30% OFF", "BUY 1 GET 1"
  final String validTill; // human-readable date string
  final IconData icon;
  final bool isFeatured;

  const Offer({
    required this.id,
    required this.title,
    required this.description,
    required this.discountLabel,
    required this.validTill,
    required this.icon,
    this.isFeatured = false,
  });
}

const List<Offer> demoOffers = [
  Offer(
    id: 'o1',
    title: 'New Year Transformation',
    description: 'Sign up for any annual plan and get 2 months free.',
    discountLabel: '2 MONTHS FREE',
    validTill: 'Valid till 31 Jul 2026',
    icon: Icons.celebration_rounded,
    isFeatured: true,
  ),
  Offer(
    id: 'o2',
    title: 'Refer & Earn',
    description: 'Refer a friend and both of you get ₹500 off your next renewal.',
    discountLabel: '₹500 OFF',
    validTill: 'Ongoing offer',
    icon: Icons.group_add_rounded,
    isFeatured: true,
  ),
  Offer(
    id: 'o3',
    title: 'Supplement Combo Deal',
    description: 'Whey Protein + Creatine combo at a special bundle price this month.',
    discountLabel: '20% OFF',
    validTill: 'Valid till 15 Jul 2026',
    icon: Icons.local_dining_rounded,
  ),
  Offer(
    id: 'o4',
    title: 'Student Discount',
    description: 'Flat discount on monthly memberships for students with valid ID.',
    discountLabel: '15% OFF',
    validTill: 'Ongoing offer',
    icon: Icons.school_rounded,
  ),
  Offer(
    id: 'o5',
    title: 'Early Bird Slot',
    description: 'Discounted membership for members training before 8 AM.',
    discountLabel: '10% OFF',
    validTill: 'Ongoing offer',
    icon: Icons.wb_twilight_rounded,
  ),
];
