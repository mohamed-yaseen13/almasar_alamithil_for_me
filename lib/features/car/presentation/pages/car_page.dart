import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/car_details_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/car_features_list_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/small_login_form_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/terms_widget.dart';
import 'package:almasar_alamithil/features/coupon/presentation/widgets/coupon_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/order_conditions_list_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/section_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/order_delivery_list_widget.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/payment_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CarPage extends StatelessWidget {
  final CarEntity car;

  const CarPage({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final createOrderProvider = context.watch<CreateOrderProvider>();

    return Scaffold(
      appBar: AppBarWidget(
        title: 'car_details',
        isThereActions: true,
        isFavorited: car.isFavorited,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 12.h),
            Image.asset(
              car.image,
              width: double.infinity,
              height: 236.h,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CarDetailsWidget(car: car),
                  SizedBox(height: 24.h),
                  SectionWidget(
                    text: 'car_features',
                    child: CarFeaturesListWidget(car: car),
                  ),
                  SizedBox(height: 24.h),
                  SectionWidget(
                    text: 'order_conditions',
                    child: OrderConditionsListWidget(),
                  ),
                  SizedBox(height: 24.h),
                  OrderDeliveryListWidget(),
                  // validation widget
                  SizedBox(height: 24.h),
                  ListTextFieldWidget(inputs: createOrderProvider.orderInputs),
                  // validation widget
                  SizedBox(height: 24.h),
                  if (context.read<ProfileProvider>().userEntity == null)
                    SmallLoginFormWidget(),
                  SizedBox(height: 24.h),
                  CouponWidget(),
                  SizedBox(height: 24.h),
                  SectionWidget(
                    text: 'accept_terms',
                    borderRedius: 12.r,
                    height: 78.h,
                    child: TermsWidget(),
                  ),
                  // validation widget
                  SizedBox(height: 24.h),
                  SectionWidget(
                    text: 'payment',
                    borderRedius: 12.r,
                    height: 180.h,
                    child: PaymentWidget(),
                  ),
                  SizedBox(height: 64.h),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBarWidget(
        child: CarBottomNavBarWidget(),
      ),
    );
  }
}
