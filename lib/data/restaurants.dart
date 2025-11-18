import 'package:flutter/material.dart';

@immutable
class Restaurant {
  const Restaurant({
    required this.name,
    required this.rating,
    required this.cuisinesSummary,
    required this.itemsCount,
    required this.categoriesCount,
    required this.isOpen,
    required this.scheduleText,
  });

  final String name;
  final double rating;
  final String cuisinesSummary;
  final int itemsCount;
  final int categoriesCount;
  final bool isOpen;
  final String scheduleText;

  String get availabilityLabel =>
      '$itemsCount available items • $categoriesCount categories';
}

const List<Restaurant> restaurantsList = [
  Restaurant(
    name: 'Pizza Den',
    rating: 4.4,
    cuisinesSummary: 'Pizza (Veg), Pizza (Non-Veg), Stromboli +26 more',
    itemsCount: 276,
    categoriesCount: 29,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'ABI\'S Kitchen',
    rating: 3.9,
    cuisinesSummary: 'Noodles, Soup, Rice +15 more',
    itemsCount: 159,
    categoriesCount: 18,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Gokul Pure Veg',
    rating: 4.2,
    cuisinesSummary: 'South Indian, Soup, Poori Sabji +13 more',
    itemsCount: 187,
    categoriesCount: 16,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Daawat',
    rating: 3.9,
    cuisinesSummary: 'Soup, Tandoori, Starter (Veg) +8 more',
    itemsCount: 118,
    categoriesCount: 11,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Chhote Nawab',
    rating: 4.3,
    cuisinesSummary:
        'Soup (Veg), Soup (Non-Veg), Starter (Veg) +18 more',
    itemsCount: 307,
    categoriesCount: 21,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Zum Zum',
    rating: 3.7,
    cuisinesSummary: 'Biryani, Twister, Sandwich +9 more',
    itemsCount: 90,
    categoriesCount: 12,
    isOpen: false,
    scheduleText: 'Opens at 5:00 PM',
  ),
  Restaurant(
    name: 'Renuka',
    rating: 4.0,
    cuisinesSummary: 'Dosa, Soup, Salad +14 more',
    itemsCount: 251,
    categoriesCount: 17,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Paapi Pet',
    rating: 4.4,
    cuisinesSummary:
        'Chinese Non-Veg Starter, Chinese Veg Starter, Tandoori Non-Veg Starters +14 more',
    itemsCount: 178,
    categoriesCount: 17,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Zaiqua',
    rating: 3.9,
    cuisinesSummary: 'Breads, Biryani, Shawarma +13 more',
    itemsCount: 141,
    categoriesCount: 16,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Paapi Pet 3.0',
    rating: 4.0,
    cuisinesSummary: 'MANDI, SOUP : VEG, SOUP : NON VEG +17 more',
    itemsCount: 220,
    categoriesCount: 20,
    isOpen: false,
    scheduleText: 'Closed for today',
  ),
];

