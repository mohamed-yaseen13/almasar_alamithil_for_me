import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/order_details_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_detail_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderDetailsListWidget extends StatelessWidget {
  final OrderDetailsEntity order;

  const OrderDetailsListWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('order', 'order_details'),
          style: context.text.titleMedium,
        ),
        SizedBox(height: 12.h),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Color(0xFFE2E2E5)),
            boxShadow: [
              BoxShadow(
                color: context.colors.primary.withAlpha(2),
                blurRadius: 20.r,
                spreadRadius: 0,
                offset: Offset(0.w, 4.h),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(order.orderDetailsList.length, (index) {
              return OrderDetailWidget(
                detail: order.orderDetailsList[index],
                color:
                    index == order.orderDetailsList.length - 1 &&
                        order.isCouponApplied
                    ? context.colors.primary
                    : null,
                radiusTop: index == 0 ? 12.r : null,
                radiusBottom: index == order.orderDetailsList.length - 1
                    ? 12.r
                    : null,
              );
            }),
          ),
        ),
      ],
    );
  }
}
