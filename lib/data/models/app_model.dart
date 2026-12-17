import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class AppModel {
  final String id;
  final String name;
  final String executablePath;
  final String? iconPath;
  final IconData icon;
  final String category;
  final int sortOrder;
  final bool isFavorite;
  final bool isPinned;
  final DateTime addedAt;
  final int launchCount;

  const AppModel({
    required this.id,
    required this.name,
    required this.executablePath,
    this.iconPath,
    required this.icon,
    required this.category,
    this.sortOrder = 0,
    this.isFavorite = false,
    this.isPinned = false,
    required this.addedAt,
    this.launchCount = 0,
  });

  static const _uuid = Uuid();

  factory AppModel.create({
    required String name,
    required String executablePath,
    IconData? icon,
    String? iconPath,
    String category = 'Utilities',
    int sortOrder = 0,
    bool isFavorite = false,
    bool isPinned = false,
  }) {
    return AppModel(
      id: _uuid.v4(),
      name: name,
      executablePath: executablePath,
      iconPath: iconPath,
      icon: icon ?? Icons.apps,
      category: category,
      sortOrder: sortOrder,
      isFavorite: isFavorite,
      isPinned: isPinned,
      addedAt: DateTime.now(),
    );
  }

  AppModel copyWith({
    String? id,
    String? name,
    String? executablePath,
    String? iconPath,
    IconData? icon,
    String? category,
    int? sortOrder,
    bool? isFavorite,
    bool? isPinned,
    DateTime? addedAt,
    int? launchCount,
  }) {
    return AppModel(
      id: id ?? this.id,
      name: name ?? this.name,
      executablePath: executablePath ?? this.executablePath,
      iconPath: iconPath ?? this.iconPath,
      icon: icon ?? this.icon,
      category: category ?? this.category,
      sortOrder: sortOrder ?? this.sortOrder,
      isFavorite: isFavorite ?? this.isFavorite,
      isPinned: isPinned ?? this.isPinned,
      addedAt: addedAt ?? this.addedAt,
      launchCount: launchCount ?? this.launchCount,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'executablePath': executablePath,
        'iconPath': iconPath,
        'iconCodePoint': icon.codePoint,
        'iconFontFamily': icon.fontFamily,
        'category': category,
        'sortOrder': sortOrder,
        'isFavorite': isFavorite,
        'isPinned': isPinned,
        'addedAt': addedAt.toIso8601String(),
        'launchCount': launchCount,
      };

  factory AppModel.fromJson(Map<String, dynamic> json) => AppModel(
        id: json['id'] as String,
        name: json['name'] as String,
        executablePath: json['executablePath'] as String,
        iconPath: json['iconPath'] as String?,
        icon: IconData(
          json['iconCodePoint'] as int,
          fontFamily: json['iconFontFamily'] as String?,
        ),
        category: json['category'] as String? ?? 'Utilities',
        sortOrder: json['sortOrder'] as int? ?? 0,
        isFavorite: json['isFavorite'] as bool? ?? false,
        isPinned: json['isPinned'] as bool? ?? false,
        addedAt: DateTime.parse(json['addedAt'] as String),
        launchCount: json['launchCount'] as int? ?? 0,
      );

  @override
  String toString() => 'AppModel(name: $name, category: $category)';
}
