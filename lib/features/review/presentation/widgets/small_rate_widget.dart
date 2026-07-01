import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/rate_widget.dart';
import 'package:flutter/material.dart';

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
        RateWidget(
          size: 19,
          onTap: entity['on_tap'],
          rateFromProvider: entity['rate_from_provider'],
        ),
      ],
    );
  }
}
