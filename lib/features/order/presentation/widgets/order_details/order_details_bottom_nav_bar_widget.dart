import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/order_details_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_status_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderDetailsBottomNavBarWidget extends StatelessWidget {
  final OrderDetailsEntity order;

  const OrderDetailsBottomNavBarWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final orderStatusProvider = context.watch<OrderStatusProvider>();

    return orderStatusProvider.activeStep == 2
        ? Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            child: Container(
              width: double.infinity,
              height: 80.h,
              decoration: BoxDecoration(
                color: Color(0xFFDAE1FF).withAlpha(80),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  children: [
                    SvgWidget(svg: AppImages.errorIcon),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        LanguageProvider.translate('order', 'prepare_car'),
                        style: context.text.bodyMedium!.copyWith(
                          color: context.colors.primary,
                        ),
                        maxLines: 2,
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        : orderStatusProvider.activeStep == 3
        ? ButtonWidget(
            onTap: () {},
            text: 'add_time',
            borderColor: context.colors.primary,
            color: Colors.white,
            textStyle: context.text.bodyMedium!.copyWith(
              color: context.colors.primary,
            ),
            widget: SvgWidget(svg: AppImages.dateToIcon),
          )
        : orderStatusProvider.activeStep == 4
        ? ButtonWidget(
            onTap: () {
              context.read<ReviewProvider>().goTo(order);
            },
            text: 'review',
          )
        : SizedBox();
  }
}
