import 'package:almasar_alamithil/core/widgets/see_all_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/providers/home_provider.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/order_category_widget.dart';
import 'package:almasar_alamithil/features/order/domain/entities/home_page/order_category_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderCategoriesListWidget extends StatelessWidget {
  const OrderCategoriesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = context.read<HomeProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SeeAllWidget(text: 'categories', seeAll: false),
        SizedBox(height: 12.h),
        Row(
          spacing: 12.w,
          children: List.generate(orderCategoriesList.length, (index) {
            return Expanded(
              child: GestureDetector(
                onTap: () async {
                  homeProvider.orderCategoriesOnTap(index);
                },
                child: OrderCategoryWidget(entity: orderCategoriesList[index]),
              ),
            );
          }),
        ),
      ],
    );
  }
}
