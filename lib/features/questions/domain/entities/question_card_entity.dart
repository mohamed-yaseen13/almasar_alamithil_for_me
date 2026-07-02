import 'package:flutter/material.dart';

class QuestionCardEntity {
  String name;
  Color color;
  String icon;
  Function() onTap;

  QuestionCardEntity({
    required this.color,
    required this.icon,
    required this.name,
    required this.onTap,
  });
}
