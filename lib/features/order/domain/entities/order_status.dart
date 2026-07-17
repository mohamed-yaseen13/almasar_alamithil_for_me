import 'package:flutter/material.dart';

enum OrderStatus {
  pending({"text": "pending", "color": Color(0xffE9A90A)}),

  accepted({"text": "accepted", "color": Colors.green}),

  wayToUser({"text": "way_to_user", "color": Color(0xff3B82F6)}),

  arrived({"text": "arrived", "color": Color(0xff3B82F6)}),

  inProgress({"text": "in_progress", "color": Color(0xffEAB308)}),

  completed({"text": "completed", "color": Colors.green}),

  cancelled({"text": "cancelled", "color": Colors.red});

  final Map<String, dynamic> info;

  const OrderStatus(this.info);

  static OrderStatus getFromString(String? text) {
    return OrderStatus.values.firstWhere(
      (element) => element.info["text"] == text,
      orElse: () => OrderStatus.pending,
    );
  }

  String get text => info["text"];

  Color get color => info["color"];

  bool get isCancelled => this == OrderStatus.cancelled;

  bool get isEnded =>
      this == OrderStatus.completed || this == OrderStatus.cancelled;

  bool get isActive => !isEnded;
}
