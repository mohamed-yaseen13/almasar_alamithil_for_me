import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/rating_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/rate_widget.dart';
import 'package:flutter/material.dart';
import 'package:simple_star_rating/simple_star_rating.dart';

class SmallRateWidget extends StatelessWidget {
  final Map<String, dynamic> entity;

  const SmallRateWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          LanguageProvider.translate('review', entity['text']),
          style: context.text.bodyMedium,
        ),
        RatingWidget(onRate: entity['on_tap'],iconSize: 19,
        showText: false,rate: entity['rate_from_provider'],),

      ],
    );
  }
}
