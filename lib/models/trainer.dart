class Trainer {
  final String id;
  final String name;
  final String specialty;
  final String imageAsset;
  final double rating;
  final int yearsExperience;
  final List<String> tags;

  const Trainer({
    required this.id,
    required this.name,
    required this.specialty,
    required this.imageAsset,
    required this.rating,
    required this.yearsExperience,
    required this.tags,
  });
}

const List<Trainer> demoTrainers = [
  Trainer(
    id: 't1',
    name: 'Arjun Menon',
    specialty: 'Strength & Powerlifting',
    imageAsset: 'assets/images/logo.jpg',
    rating: 4.9,
    yearsExperience: 8,
    tags: ['Strength', 'Powerlifting', 'Mobility'],
  ),
  Trainer(
    id: 't2',
    name: 'Diya Nair',
    specialty: 'HIIT & Functional Training',
    imageAsset: 'assets/images/logo.jpg',
    rating: 4.8,
    yearsExperience: 6,
    tags: ['HIIT', 'Functional', 'Core'],
  ),
  Trainer(
    id: 't3',
    name: 'Ravi Pillai',
    specialty: 'Bodybuilding & Nutrition',
    imageAsset: 'assets/images/logo.jpg',
    rating: 5.0,
    yearsExperience: 11,
    tags: ['Bodybuilding', 'Nutrition', 'Bulking'],
  ),
  Trainer(
    id: 't4',
    name: 'Sneha Varma',
    specialty: 'Yoga & Mobility',
    imageAsset: 'assets/images/logo.jpg',
    rating: 4.7,
    yearsExperience: 5,
    tags: ['Yoga', 'Flexibility', 'Recovery'],
  ),
];
