import 'package:get/get.dart';

class SpendSummaryController extends GetxController {
  final monthlySpend = 28450.0.obs;
  final monthlyChangePercent = 12.4.obs;
  final monthlyChangePositive = false.obs;

  final categories = <CategorySpend>[
    CategorySpend(
      name: 'Food',
      amount: 8450.35,
      icon: '🍔',
      color: 0xFFFFE7D6,
    ),
    CategorySpend(
      name: 'Travel',
      amount: 6240.0,
      icon: '✈️',
      color: 0xFFDDF4FF,
    ),
    CategorySpend(
      name: 'Shopping',
      amount: 9720.4,
      icon: '🛍️',
      color: 0xFFFFE6F0,
    ),
    CategorySpend(
      name: 'Transport',
      amount: 3120.0,
      icon: '🚌',
      color: 0xFFE9ECFF,
    ),
    CategorySpend(
      name: 'Bills',
      amount: 4180.0,
      icon: '🧾',
      color: 0xFFE8F8E8,
    ),
    CategorySpend(
      name: 'Health',
      amount: 1840.5,
      icon: '💊',
      color: 0xFFFFF4D8,
    ),
    CategorySpend(
      name: 'Entertainment',
      amount: 3250.0,
      icon: '🎮',
      color: 0xFFF2E6FF,
    ),
  ].obs;

  final transactions = <SpendTransaction>[
    for (var i = 0; i < 57; i++)
      SpendTransaction(
        title: _titles[i % _titles.length],
        subtitle: _subtitles[i % _subtitles.length],
        amount: _amounts[i % _amounts.length],
        dateLabel: 'May ${((i % 28) + 1).toString().padLeft(2, '0')}',
        icon: _icons[i % _icons.length],
      ),
  ].obs;

  static const _titles = [
    'Fresh groceries',
    'Cab ride',
    'Coffee & snack',
    'Online order',
    'Lunch with team',
    'Movie night',
    'Flight booking',
  ];

  static const _subtitles = [
    'Supermart',
    'Metro',
    'Cafe',
    'E-commerce',
    'Restaurant',
    'Cinema',
    'Airline',
  ];

  static const _amounts = [
    -540.0,
    -220.0,
    -120.0,
    -1899.0,
    -760.0,
    -350.0,
    -12450.0,
  ];

  static const _icons = [
    '🛒',
    '🚕',
    '☕',
    '🛍️',
    '🍽️',
    '🎬',
    '✈️',
  ];
}

class CategorySpend {
  CategorySpend({
    required this.name,
    required this.amount,
    required this.icon,
    required this.color,
  });

  final String name;
  final double amount;
  final String icon;
  final int color;
}

class SpendTransaction {
  SpendTransaction({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.dateLabel,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final double amount;
  final String dateLabel;
  final String icon;
}
