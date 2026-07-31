import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/order_condition_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderConditionsListWidget extends StatelessWidget {
  const OrderConditionsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<OrderConditionEntity> conditions = [
      OrderConditionEntity(icon: AppImages.ageIcon, name: 'age'),
      OrderConditionEntity(icon: AppImages.licenseCardIcon, name: 'license'),
      OrderConditionEntity(icon: AppImages.identityCardIcon, name: 'identity'),
      OrderConditionEntity(icon: AppImages.identityCardIcon, name: 'finance'),
    ];
    return Column(
      children: List.generate(conditions.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          child: OrderConditionWidget(condition: conditions[index]),
        );
      }),
    );
  }
}
