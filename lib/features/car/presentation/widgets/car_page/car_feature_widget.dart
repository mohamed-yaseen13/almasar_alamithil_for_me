import 'package:almasar_alamithil/core/Theme/app_color.dart';
import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/feature_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarFeatureWidget extends StatelessWidget {
  final FeatureEntity entity;

  const CarFeatureWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgWidget(
          svg:
              // entity.icon
              AppImages.counterIcon,
          color: context.colors.primary
        ),
        SizedBox(width: 12.w),
        Text(
          LanguageProvider.translate('car', entity.name),
          style: context.text.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
