import 'package:flutter/material.dart';

class CategoryModel {
  final String name;
  final IconData icon;
  final Color color;

  const CategoryModel({
    required this.name,
    required this.icon,
    required this.color,
  });

  static const all = CategoryModel(
    name: 'All',
    icon: Icons.grid_view_rounded,
    color: Color(0xFF6C63FF),
  );

  static const List<CategoryModel> defaults = [
    all,
    CategoryModel(
      name: 'Development',
      icon: Icons.code_rounded,
      color: Color(0xFF4ECDC4),
    ),
    CategoryModel(
      name: 'AI',
      icon: Icons.auto_awesome_rounded,
      color: Color(0xFF845EC2),
    ),
    CategoryModel(
      name: 'Design',
      icon: Icons.design_services_rounded,
      color: Color(0xFFFF6F91),
    ),
    CategoryModel(
      name: 'School',
      icon: Icons.school_rounded,
      color: Color(0xFFFFD93D),
    ),
    CategoryModel(
      name: 'Games',
      icon: Icons.sports_esports_rounded,
      color: Color(0xFFFF6B6B),
    ),
    CategoryModel(
      name: 'Media',
      icon: Icons.movie_rounded,
      color: Color(0xFF4D96FF),
    ),
    CategoryModel(
      name: 'Utilities',
      icon: Icons.build_rounded,
      color: Color(0xFF6BCB77),
    ),
  ];
}
