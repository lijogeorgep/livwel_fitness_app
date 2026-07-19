import 'package:flutter/material.dart';

class ClassSession {
  final String id;
  final String title;
  final String trainerName;
  final String time;
  final String day;
  final int durationMinutes;
  final int spotsLeft;
  final int totalSpots;
  final IconData icon;
  final String category;

  const ClassSession({
    required this.id,
    required this.title,
    required this.trainerName,
    required this.time,
    required this.day,
    required this.durationMinutes,
    required this.spotsLeft,
    required this.totalSpots,
    required this.icon,
    required this.category,
  });
}

const List<ClassSession> demoClasses = [
  ClassSession(
    id: 'c1',
    title: 'Iron Circuit (HIIT)',
    trainerName: 'Diya Nair',
    time: '6:00 AM',
    day: 'Mon, Wed, Fri',
    durationMinutes: 45,
    spotsLeft: 4,
    totalSpots: 20,
    icon: Icons.bolt_rounded,
    category: 'HIIT',
  ),
  ClassSession(
    id: 'c2',
    title: 'Powerlifting Fundamentals',
    trainerName: 'Arjun Menon',
    time: '7:00 AM',
    day: 'Tue, Thu',
    durationMinutes: 60,
    spotsLeft: 6,
    totalSpots: 15,
    icon: Icons.fitness_center_rounded,
    category: 'Strength',
  ),
  ClassSession(
    id: 'c3',
    title: 'Mass Builder Bodybuilding',
    trainerName: 'Ravi Pillai',
    time: '5:30 PM',
    day: 'Mon - Fri',
    durationMinutes: 60,
    spotsLeft: 9,
    totalSpots: 18,
    icon: Icons.sports_gymnastics_rounded,
    category: 'Bodybuilding',
  ),
  ClassSession(
    id: 'c4',
    title: 'Flow & Recovery Yoga',
    trainerName: 'Sneha Varma',
    time: '7:00 PM',
    day: 'Tue, Thu, Sat',
    durationMinutes: 50,
    spotsLeft: 12,
    totalSpots: 20,
    icon: Icons.self_improvement_rounded,
    category: 'Yoga',
  ),
  ClassSession(
    id: 'c5',
    title: 'Core & Conditioning',
    trainerName: 'Diya Nair',
    time: '8:00 PM',
    day: 'Mon, Wed, Fri',
    durationMinutes: 40,
    spotsLeft: 3,
    totalSpots: 16,
    icon: Icons.accessibility_new_rounded,
    category: 'HIIT',
  ),
];
