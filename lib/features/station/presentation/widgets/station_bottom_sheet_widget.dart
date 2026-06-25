import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/widgets/filters_list_widget.dart';
import 'package:almasar_alamithil/features/station/presentation/widgets/stations_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StationBottomSheetWidget extends StatelessWidget {
  const StationBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LanguageProvider.translate('home', 'select_station'),
              style: context.text.headlineLarge!.copyWith(
                fontSize: 22.sp,
                color: Color(0xFF1B2A5E),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              LanguageProvider.translate('home', 'rent_car'),
              style: context.text.bodyMedium!.copyWith(
                color: Color(0xFF444650),
              ),
            ),
            SizedBox(height: 12.h),
            FiltersListWidget(),
            StationsListWidget(),
            SizedBox(height: 24.h),
            ButtonWidget(
              onTap: () {
                navPop();
              },
              text: 'confirm',
              borderRadius: 16.r,
              height: 56.h,
            ),
          ],
        ),
      ),
    );
  }
}
