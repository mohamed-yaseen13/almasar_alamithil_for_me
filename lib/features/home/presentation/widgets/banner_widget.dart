import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_operations.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BannerWidget extends StatelessWidget {
  const BannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<CarProvider>().goToSearchPage();
      },
      child: Container(
        width: double.infinity,
        height: 150.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          image: DecorationImage(
            image: AssetImage(AppImages.banner),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 8.h),
              blurRadius: 10.r,
              spreadRadius: -6.r,
              color: Color(0xFF000000).withAlpha(25),
            ),
            BoxShadow(
              offset: Offset(0, 20.h),
              blurRadius: 25.r,
              spreadRadius: -5.r,
              color: Color(0xFF000000).withAlpha(25),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            top: 24.h,
            bottom: 12.h,
            start: 8.w,
            end: 8.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                LanguageProvider.translate('banner', 'title'),
                style: context.text.headlineLarge!.copyWith(
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                LanguageProvider.translate('banner', 'subtitle'),
                style: context.text.bodyMedium!.copyWith(color: Colors.white),
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Spacer(),
                  ButtonWidget(
                    onTap: () {
                      context.read<CarProvider>().goToSearchPage();
                    },
                    text: 'order',
                    width: 98.w,
                    height: 37.h,
                    color: Colors.white,
                    textStyle: context.text.bodyMedium!.copyWith(
                      color: context.colors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
