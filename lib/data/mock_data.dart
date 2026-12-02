import 'package:flutter/material.dart';
import '../models/feed_item.dart';
import '../models/service_item.dart';

class MockData {
  static const List<ServiceItem> services = [
    ServiceItem(name: 'Food', icon: Icons.ramen_dining, color: Colors.orange),
    ServiceItem(name: 'Transport', icon: Icons.directions_car, color: Colors.green),
    ServiceItem(name: 'Express', icon: Icons.inventory_2, color: Colors.amber),
    ServiceItem(name: 'Mall', icon: Icons.shopping_bag, color: Colors.pinkAccent),
    ServiceItem(name: 'Mart', icon: Icons.shopping_basket, color: Colors.green),
    ServiceItem(name: 'GoNow', icon: Icons.electric_rickshaw, color: Colors.redAccent),
    ServiceItem(name: 'Nham24', icon: Icons.delivery_dining, color: Colors.teal),
    ServiceItem(name: 'Ride later', icon: Icons.event_available, color: Colors.green),
    ServiceItem(name: 'Car', icon: Icons.local_taxi, color: Colors.green),
    ServiceItem(name: 'TukTuk', icon: Icons.airport_shuttle, color: Colors.green),
    ServiceItem(name: 'Bike', icon: Icons.two_wheeler, color: Colors.green),
    ServiceItem(name: 'Gifts', icon: Icons.card_giftcard, color: Colors.amber),
  ];

  static const List<FeedItem> feedItems = [
    // 1. Seafood
    FeedItem(
      imageUrl: 'https://images.unsplash.com/photo-1565680018434-b513d5e5fd47?auto=format&fit=crop&w=600&q=80',
      isAd: true,
    ),
    // 2. Fresh Green Juice / Drink
    FeedItem(
      imageUrl: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=600&q=80',
      isAd: false,
    ),
    // 3. Burger & Fries
    FeedItem(
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=80',
      isAd: true,
    ),
    // 4. Iced Coffee / Milk Tea
    FeedItem(
      imageUrl: 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=600&q=80',
      isAd: false,
    ),
    // 5. Sushi Platter
    FeedItem(
      imageUrl: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?auto=format&fit=crop&w=600&q=80',
      isAd: true,
    ),
    // 6. Pizza
    FeedItem(
      imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=600&q=80',
      isAd: false,
    ),
  ];
}