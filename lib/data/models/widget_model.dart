import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

enum WidgetType {
  clock,
  date,
  battery,
  cpu,
  ram,
  gpu,
  network,
  weather,
  calendar,
  tasks,
}

class WidgetModel {
  final String id;
  final WidgetType type;
  Offset position;
  bool isVisible;

  WidgetModel({
    required this.id,
    required this.type,
    this.position = Offset.zero,
    this.isVisible = true,
  });

  static const _uuid = Uuid();

  factory WidgetModel.create(WidgetType type) {
    return WidgetModel(
      id: _uuid.v4(),
      type: type,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'x': position.dx,
        'y': position.dy,
        'isVisible': isVisible,
      };

  factory WidgetModel.fromJson(Map<String, dynamic> json) => WidgetModel(
        id: json['id'] as String,
        type: WidgetType.values.firstWhere(
          (t) => t.name == json['type'],
        ),
        position: Offset(
          (json['x'] as num).toDouble(),
          (json['y'] as num).toDouble(),
        ),
        isVisible: json['isVisible'] as bool? ?? true,
      );
}
