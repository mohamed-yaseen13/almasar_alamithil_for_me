import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/order_condition_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:almasar_alamithil/features/rental_conditions/presentation/providers/rental_conditions_provider.dart';

class OrderConditionsListWidget extends StatelessWidget {
  const OrderConditionsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final conditions = context.watch<RentalConditionsProvider>().data;
    if (conditions == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (conditions.isEmpty) {
      return const SizedBox();
    }
    const icons = [
      AppImages.ageIcon,
      AppImages.licenseCardIcon,
      AppImages.identityCardIcon,
      AppImages.identityCardIcon,
    ];
    return Column(
      children: List.generate(conditions.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          child: OrderConditionWidget(
            icon: icons[index % icons.length],
            name: conditions[index].name,
          ),
        );
      }),
    );
  }
}
