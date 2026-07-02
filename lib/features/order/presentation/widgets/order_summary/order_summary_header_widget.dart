import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderSummaryHeaderWidget extends StatelessWidget {
  const OrderSummaryHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            context.read<NavBarProvider>().goTo();
          },
          child: Icon(Icons.arrow_back_ios, size: 24.sp),
        ),
        Expanded(
          child: Center(
            child: Text(
              LanguageProvider.translate('app_bar', 'order_summary'),
              style: context.text.headlineLarge!.copyWith(fontSize: 20.sp),
            ),
          ),
        ),
        SizedBox(width: 24.w),
      ],
    );
  }
}
