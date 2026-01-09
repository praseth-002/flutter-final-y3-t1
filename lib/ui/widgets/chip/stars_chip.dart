// Widget to disaply a restaurant stars chip
import 'package:final_exam/models/restaurant.dart';
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  const StarsChip({super.key, required this.restaurantStars});

  final int restaurantStars;

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(Icons.star, size: 18), label: Text(restaurantStars.toString()));
  }
}
