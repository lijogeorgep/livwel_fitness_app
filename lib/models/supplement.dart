import 'package:flutter/material.dart';

class Supplement {
  final String id;
  final String name;
  final String brand;
  final String category; // Protein, Pre-Workout, Mass Gainer, Vitamins, Accessories
  final String price;
  final bool inStock;
  final IconData icon;

  const Supplement({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    required this.inStock,
    required this.icon,
  });
}

const List<Supplement> demoSupplements = [
  Supplement(
    id: 's1',
    name: 'Whey Protein Gold (1kg)',
    brand: 'LIVWEL Nutrition',
    category: 'Protein',
    price: '₹2,499',
    inStock: true,
    icon: Icons.fitness_center_rounded,
  ),
  Supplement(
    id: 's2',
    name: 'Creatine Monohydrate (250g)',
    brand: 'LIVWEL Nutrition',
    category: 'Performance',
    price: '₹999',
    inStock: true,
    icon: Icons.bolt_rounded,
  ),
  Supplement(
    id: 's3',
    name: 'Mass Gainer Pro (3kg)',
    brand: 'IronCore',
    category: 'Mass Gainer',
    price: '₹3,299',
    inStock: false,
    icon: Icons.local_dining_rounded,
  ),
  Supplement(
    id: 's4',
    name: 'BCAA Energy Pre-Workout',
    brand: 'PulseFuel',
    category: 'Pre-Workout',
    price: '₹1,599',
    inStock: true,
    icon: Icons.flash_on_rounded,
  ),
  Supplement(
    id: 's5',
    name: 'Multivitamin Daily',
    brand: 'VitaCore',
    category: 'Vitamins',
    price: '₹699',
    inStock: true,
    icon: Icons.health_and_safety_rounded,
  ),
  Supplement(
    id: 's6',
    name: 'Shaker Bottle 700ml',
    brand: 'LIVWEL Gear',
    category: 'Accessories',
    price: '₹349',
    inStock: true,
    icon: Icons.local_drink_rounded,
  ),
  Supplement(
    id: 's7',
    name: 'Omega-3 Fish Oil',
    brand: 'VitaCore',
    category: 'Vitamins',
    price: '₹899',
    inStock: true,
    icon: Icons.medication_liquid_rounded,
  ),
  Supplement(
    id: 's8',
    name: 'Lifting Straps',
    brand: 'LIVWEL Gear',
    category: 'Accessories',
    price: '₹449',
    inStock: false,
    icon: Icons.back_hand_rounded,
  ),
];

const List<String> supplementCategories = [
  'All',
  'Protein',
  'Performance',
  'Mass Gainer',
  'Pre-Workout',
  'Vitamins',
  'Accessories',
];
