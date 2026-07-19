class MembershipPlan {
  final String id;
  final String name;
  final String price;
  final String billingCycle;
  final List<String> features;
  final bool isPopular;

  const MembershipPlan({
    required this.id,
    required this.name,
    required this.price,
    required this.billingCycle,
    required this.features,
    this.isPopular = false,
  });
}

const List<MembershipPlan> demoPlans = [
  MembershipPlan(
    id: 'p1',
    name: 'Basic',
    price: '₹1,499',
    billingCycle: '/ month',
    features: [
      'Full gym floor access',
      'Locker room access',
      '1 group class / week',
    ],
  ),
  MembershipPlan(
    id: 'p2',
    name: 'Premium',
    price: '₹2,999',
    billingCycle: '/ month',
    features: [
      'Unlimited gym floor access',
      'Unlimited group classes',
      '2 personal training sessions / month',
      'Diet & nutrition consultation',
    ],
    isPopular: true,
  ),
  MembershipPlan(
    id: 'p3',
    name: 'Elite',
    price: '₹4,999',
    billingCycle: '/ month',
    features: [
      'Everything in Premium',
      'Unlimited personal training',
      'Dedicated trainer & meal plan',
      'Priority class booking',
    ],
  ),
];
