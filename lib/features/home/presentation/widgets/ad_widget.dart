import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_operations.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AdWidget extends StatelessWidget {
  const AdWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<CarProvider>().goToSearchPage();
      },
      child: Container(
        width: 1.sw,
        height: 50.h,
        decoration: BoxDecoration(color: Colors.red),
        child: Center(
          child: Text(
            LanguageProvider.translate('ad', 'ad'),
            style: context.text.headlineLarge!.copyWith(
              fontSize: 14.sp,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
