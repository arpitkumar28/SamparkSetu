import 'package:flutter/material.dart';

class RewardItem {
  final String id;
  final String title;
  final String cost;
  final IconData icon;
  final Color color;

  RewardItem({
    required this.id,
    required this.title,
    required this.cost,
    required this.icon,
    required this.color,
  });
}
