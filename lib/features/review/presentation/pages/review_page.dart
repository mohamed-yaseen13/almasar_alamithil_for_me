import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_operations.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/over_all_rate_widget.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/review_car_name_and_date_widget.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/review_tabs_list_widget.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/small_rates_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ReviewPage extends StatelessWidget {
  final OrderEntity order;

  const ReviewPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final reviewProvider = context.watch<ReviewProvider>();

    return Scaffold(
      appBar: AppBarWidget(title: 'review'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 24.h),
            Image.asset(
              // order.car.image!.image,
              AppImages.car1,
              width: double.infinity,
              height: 236.h,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Column(
                spacing: 24.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReviewCarNameAndDateWidget(order: order),
                  OverAllRateWidget(),
                  SmallRatesListWidget(),
                  ReviewTabsListWidget(),
                  ListTextFieldWidget(
                    inputs: reviewProvider.reviewInputs,
                    color: Color(0xFFF3F3F6),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBarWidget(
        child: ButtonWidget(
          onTap: () {
            reviewProvider.sumbit();
          },
          text: 'send',
        ),
      ),
    );
  }
}
