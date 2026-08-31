import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_rate_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';

class CarNameRowWidget extends StatelessWidget {
  final CarEntity car;

  const CarNameRowWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          LanguageProvider.translate('car', car.name),
          style: context.text.bodyMedium,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        Spacer(),
        // if((car.rate??0)>0)CarRateWidget(rate: car.rate.toString()),
      ],
    );
  }
}
