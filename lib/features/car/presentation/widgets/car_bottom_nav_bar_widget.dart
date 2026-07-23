import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_submit_operations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CarBottomNavBarWidget extends StatelessWidget {
  final CarEntity car;

  const CarBottomNavBarWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 12.sp,
      fontWeight: FontWeight.w500,
    );

    final provider = context.watch<CreateOrderProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.h),
      child: SizedBox(
        height: 56.h,
        child: Row(
          spacing: 12.w,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LanguageProvider.translate(
                    'car',
                    car.type == 'day' ? 'total_per_day' : "total_per_month",
                  ),
                  style: style,
                ),
                Expanded(
                  child: Row(
                    spacing: 4.w,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        provider.totalPerDay?.toStringAsFixed(2) ??
                            car.finalPrice.toStringAsFixed(2),
                        style: context.text.headlineLarge!.copyWith(
                          color: context.colors.primary,
                          height: 1
                        ),
                      ),
                      SvgWidget(
                        svg: AppImages.walletCurrencyIcon,
                        width: 22.w,
                        height: 16.h,
                        color: context.colors.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (car.active)
              Expanded(
                child: ButtonWidget(
                  onTap: () {
                    context.read<CreateOrderProvider>().submitCreatingOrder();
                  },
                  text: 'order',
                ),
              ),
          ],
        ),
      ),
    );
  }
}
