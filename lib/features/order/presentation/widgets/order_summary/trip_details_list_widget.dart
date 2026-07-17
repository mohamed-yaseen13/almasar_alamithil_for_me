import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_summary/trip_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TripDetailsListWidget extends StatelessWidget {
  final OrderEntity order;

  const TripDetailsListWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('order', 'trip_details'),
          style: context.text.titleMedium,
        ),
        SizedBox(height: 12.h),
        ...List.generate(order.tripDetails.length, (index) {
          if (index == order.tripDetails.length - 1) {
            return const SizedBox.shrink();
          }

          if (index == order.tripDetails.length - 2) {
            return Row(
              children: [
                Expanded(
                  child: TripDetailsWidget(entity: order.tripDetails[index]),
                ),
                Expanded(
                  child: TripDetailsWidget(
                    entity: order.tripDetails[index + 1],
                  ),
                ),
              ],
            );
          }

          return Column(
            children: [
              TripDetailsWidget(entity: order.tripDetails[index]),
              SizedBox(height: 8.h),
              Divider(color: Color(0xFFEDEDF3)),
              SizedBox(height: 8.h),
            ],
          );
        }),
        SizedBox(height: 12.h),
        Container(
          width: double.infinity,
          height: 32.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: context.colors.primary.withAlpha(25),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                LanguageProvider.translate(
                  'rent_periods',
                  order.totalRentPeriodString,
                ),
                style: context.text.headlineLarge!.copyWith(
                  fontSize: 12.sp,
                  color: context.colors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
