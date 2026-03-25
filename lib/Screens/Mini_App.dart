import 'package:flutter/material.dart';

//  Category enum
enum MiniAppCategory {
  all('All', Icons.grid_view_rounded),
  shopping('Shopping', Icons.shopping_bag_rounded),
  transport('Transport', Icons.directions_car_rounded),
  food('Food', Icons.restaurant_rounded),
  finance('Finance', Icons.account_balance_wallet_rounded),
  health('Health', Icons.favorite_rounded),
  travel('Travel', Icons.flight_rounded),
  entertainment('Entertainment', Icons.videogame_asset_rounded),
  news('News', Icons.newspaper_rounded),
  utilities('Utilities', Icons.build_rounded);

  final String label;
  final IconData icon;
  const MiniAppCategory(this.label, this.icon);
}

//  Model

class MiniApp {
  final String id;
  final String name;
  final String description;
  final MiniAppCategory category;
  final String url;
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final double rating;
  final String version;
  final bool isNew;
  final bool isOfficial;
  DateTime? lastUsed;
  bool isPinned;

  MiniApp({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.url,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    this.rating = 4.5,
    this.version = '1.0.0',
    this.isNew = false,
    this.isOfficial = false,
    this.lastUsed,
    this.isPinned = false,
  });

  MiniApp copyWith({bool? isPinned, DateTime? lastUsed}) {
    return MiniApp(
      id: id,
      name: name,
      description: description,
      category: category,
      url: url,
      icon: icon,
      iconBackground: iconBackground,
      iconColor: iconColor,
      rating: rating,
      version: version,
      isNew: isNew,
      isOfficial: isOfficial,
      lastUsed: lastUsed ?? this.lastUsed,
      isPinned: isPinned ?? this.isPinned,
    );
  }
}

//  Sample data

final List<MiniApp> allMiniApps = [
  // Shopping
  MiniApp(
    id: 'quickshop',
    name: 'QuickShop',
    description: 'Online grocery & daily needs',
    category: MiniAppCategory.shopping,
    url: 'https://example.com/quickshop',
    icon: Icons.shopping_cart_rounded,
    iconBackground: const Color(0xFFFFF3E0),
    iconColor: const Color(0xFFE65100),
    rating: 4.8,
    isOfficial: true,
    isPinned: true,
    lastUsed: DateTime.now().subtract(const Duration(minutes: 5)),
  ),
  MiniApp(
    id: 'fashion',
    name: 'StyleHub',
    description: 'Fashion & clothing store',
    category: MiniAppCategory.shopping,
    url: 'https://example.com/stylehub',
    icon: Icons.checkroom_rounded,
    iconBackground: const Color(0xFFFCE4EC),
    iconColor: const Color(0xFFC62828),
    rating: 4.3,
    isNew: true,
  ),

  // Transport
  MiniApp(
    id: 'ridenow',
    name: 'RideNow',
    description: 'Book rides instantly',
    category: MiniAppCategory.transport,
    url: 'https://example.com/ridenow',
    icon: Icons.local_taxi_rounded,
    iconBackground: const Color(0xFFE3F2FD),
    iconColor: const Color(0xFF1565C0),
    rating: 4.7,
    isOfficial: true,
    isPinned: true,
    lastUsed: DateTime.now().subtract(const Duration(hours: 2)),
  ),
  MiniApp(
    id: 'bikego',
    name: 'BikeGo',
    description: 'Rent bikes & scooters',
    category: MiniAppCategory.transport,
    url: 'https://example.com/bikego',
    icon: Icons.electric_bike_rounded,
    iconBackground: const Color(0xFFE8F5E9),
    iconColor: const Color(0xFF2E7D32),
    rating: 4.1,
    isNew: true,
  ),

  // Food
  MiniApp(
    id: 'foodexpress',
    name: 'FoodExpress',
    description: 'Food delivery in 30 min',
    category: MiniAppCategory.food,
    url: 'https://example.com/foodexpress',
    icon: Icons.fastfood_rounded,
    iconBackground: const Color(0xFFFCE4EC),
    iconColor: const Color(0xFFAD1457),
    rating: 4.6,
    isOfficial: true,
    isPinned: true,
    lastUsed: DateTime.now().subtract(const Duration(days: 1)),
  ),
  MiniApp(
    id: 'coffeerun',
    name: 'CoffeeRun',
    description: 'Premium coffee delivered',
    category: MiniAppCategory.food,
    url: 'https://example.com/coffeerun',
    icon: Icons.coffee_rounded,
    iconBackground: const Color(0xFFEFEBE9),
    iconColor: const Color(0xFF4E342E),
    rating: 4.9,
  ),

  // Finance
  MiniApp(
    id: 'walletpay',
    name: 'WalletPay',
    description: 'Send & receive money',
    category: MiniAppCategory.finance,
    url: 'https://example.com/walletpay',
    icon: Icons.account_balance_wallet_rounded,
    iconBackground: const Color(0xFFEDE7F6),
    iconColor: const Color(0xFF4527A0),
    rating: 4.8,
    isOfficial: true,
    isPinned: true,
  ),
  MiniApp(
    id: 'investiq',
    name: 'InvestIQ',
    description: 'Smart stock & crypto investing',
    category: MiniAppCategory.finance,
    url: 'https://example.com/investiq',
    icon: Icons.trending_up_rounded,
    iconBackground: const Color(0xFFE8F5E9),
    iconColor: const Color(0xFF1B5E20),
    rating: 4.4,
    isNew: true,
  ),

  // Health
  MiniApp(
    id: 'medplus',
    name: 'MedPlus',
    description: 'Order medicines online',
    category: MiniAppCategory.health,
    url: 'https://example.com/medplus',
    icon: Icons.medication_rounded,
    iconBackground: const Color(0xFFE0F2F1),
    iconColor: const Color(0xFF00695C),
    rating: 4.7,
    isPinned: true,
  ),
  MiniApp(
    id: 'docconsult',
    name: 'DocConsult',
    description: 'Video consult with doctors',
    category: MiniAppCategory.health,
    url: 'https://example.com/docconsult',
    icon: Icons.local_hospital_rounded,
    iconBackground: const Color(0xFFFFEBEE),
    iconColor: const Color(0xFFB71C1C),
    rating: 4.5,
    isPinned: true,
    lastUsed: DateTime.now().subtract(const Duration(days: 3)),
  ),
  MiniApp(
    id: 'fittrack',
    name: 'FitTrack',
    description: 'Workouts & fitness tracking',
    category: MiniAppCategory.health,
    url: 'https://example.com/fittrack',
    icon: Icons.fitness_center_rounded,
    iconBackground: const Color(0xFFFFF8E1),
    iconColor: const Color(0xFFF57F17),
    rating: 4.2,
  ),

  // Travel
  MiniApp(
    id: 'travelbook',
    name: 'TravelBook',
    description: 'Flights, hotels & holidays',
    category: MiniAppCategory.travel,
    url: 'https://example.com/travelbook',
    icon: Icons.flight_rounded,
    iconBackground: const Color(0xFFE3F2FD),
    iconColor: const Color(0xFF0D47A1),
    rating: 4.6,
    isPinned: true,
  ),
  MiniApp(
    id: 'stayease',
    name: 'StayEase',
    description: 'Rent homes & apartments',
    category: MiniAppCategory.travel,
    url: 'https://example.com/stayease',
    icon: Icons.villa_rounded,
    iconBackground: const Color(0xFFF3E5F5),
    iconColor: const Color(0xFF6A1B9A),
    rating: 4.3,
    isNew: true,
  ),

  // Entertainment
  MiniApp(
    id: 'gamezone',
    name: 'GameZone',
    description: 'Casual & social games',
    category: MiniAppCategory.entertainment,
    url: 'https://example.com/gamezone',
    icon: Icons.videogame_asset_rounded,
    iconBackground: const Color(0xFFFFF9C4),
    iconColor: const Color(0xFFF57F17),
    rating: 4.5,
    isPinned: true,
  ),
  MiniApp(
    id: 'streamit',
    name: 'StreamIt',
    description: 'Watch movies & shows',
    category: MiniAppCategory.entertainment,
    url: 'https://example.com/streamit',
    icon: Icons.play_circle_rounded,
    iconBackground: const Color(0xFFFFEBEE),
    iconColor: const Color(0xFFD50000),
    rating: 4.7,
  ),

  // News
  MiniApp(
    id: 'newsflash',
    name: 'NewsFlash',
    description: 'Personalized daily news',
    category: MiniAppCategory.news,
    url: 'https://example.com/newsflash',
    icon: Icons.newspaper_rounded,
    iconBackground: const Color(0xFFEEF2FF),
    iconColor: const Color(0xFF283593),
    rating: 4.4,
  ),

  // Utilities
  MiniApp(
    id: 'scanpro',
    name: 'ScanPro',
    description: 'Scan documents & QR codes',
    category: MiniAppCategory.utilities,
    url: 'https://example.com/scanpro',
    icon: Icons.document_scanner_rounded,
    iconBackground: const Color(0xFFF1F8E9),
    iconColor: const Color(0xFF33691E),
    rating: 4.6,
  ),
  MiniApp(
    id: 'weathernow',
    name: 'WeatherNow',
    description: 'Accurate weather forecasts',
    category: MiniAppCategory.utilities,
    url: 'https://example.com/weathernow',
    icon: Icons.wb_sunny_rounded,
    iconBackground: const Color(0xFFFFF8E1),
    iconColor: const Color(0xFFF9A825),
    rating: 4.3,
  ),
];
