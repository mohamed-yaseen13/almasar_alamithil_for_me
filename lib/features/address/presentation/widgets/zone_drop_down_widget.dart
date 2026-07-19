import 'package:almasar_alamithil/core/widgets/drop_down_widget.dart';
import 'package:almasar_alamithil/core/widgets/validation_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/zone/presentation/providers/areas_provider.dart';
import 'package:almasar_alamithil/features/zone/presentation/providers/cities_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ZoneDropDownWidget extends StatelessWidget {
  const ZoneDropDownWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(LanguageProvider.translate('address', 'city')),
        DropDownWidget(dropDownClass: context.read<CitiesProvider>()),
        SizedBox(height: 24.h),
        Text(LanguageProvider.translate('address', 'area')),
        DropDownWidget(dropDownClass: context.read<AreasProvider>()),
        ValidationWidget(
          conditions: [
            {
              'value': context.read<AreasProvider>().selectedArea == null,
              "text": 'area_name',
            },
          ],
        ),
      ],
    );
  }
}
