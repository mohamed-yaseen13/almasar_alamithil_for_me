import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/cars_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AdWidget extends StatelessWidget {
  const AdWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>().data;
    final text = settings?.adText?.trim().isNotEmpty == true
        ? settings!.adText!
        : LanguageProvider.translate('ad', 'ad');

    return InkWell(
      onTap: () {
        context.read<CarsProvider>().goToPage({'type': 'day'});
      },
      child: Container(
        width: 1.sw,
        height: 50.h,
        decoration: BoxDecoration(
          color: settings?.adColor != null
              ? hexToColor(settings!.adColor!, fallback: Colors.red)
              : Colors.red,
        ),
        child: Center(
          child: Text(
            text,
            style: context.text.headlineLarge!.copyWith(
              fontSize: 14.sp,
              color: settings?.adTextColor != null
                  ? hexToColor(settings!.adTextColor!, fallback: Colors.white)
                  : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
