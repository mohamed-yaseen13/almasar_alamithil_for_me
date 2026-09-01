import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_lotties.dart';
import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/core/widgets/loading_animation_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/car_details_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/car_features_list_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/car_images_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/order_delivery_form_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/terms_form_widget.dart';
import 'package:almasar_alamithil/features/coupon/presentation/widgets/coupon_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/order_conditions_list_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/reservation_addons_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/section_widget.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/create_order_payment_widget.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/widgets/profile/user_license_widget.dart';

class CarPage extends StatelessWidget {
  const CarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final createOrderProvider = context.watch<CreateOrderProvider>();
    final carDetailsProvider = context.watch<CarDetailsProvider>();
    final profileProvider = context.watch<ProfileProvider>();
    final auth = context.watch<ProfileProvider>();
    final settings = context.watch<SettingsProvider>();
    CarEntity? car = carDetailsProvider.data;
    return Scaffold(
      appBar: AppBarWidget(
        title: 'car_details',
        isThereActions: true,
        car: car,
      ),
      body: Builder(
        builder: (context) {
          if (car == null) {
            return LoadingAnimationWidget(gif: AppLottie.loading);
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 12.h),
                CarImagesWidget(car: car),
                SizedBox(height: 24.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Form(
                    key: createOrderProvider.formKey,
                    child: Column(
                      spacing: 24.h,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CarDetailsWidget(car: car),
                        if (!car.active && car.notActiveReason != null)
                          Text(
                            car.notActiveReason!,
                            style: context.text.bodyMedium!.copyWith(
                              color: Colors.red,
                            ),
                            textAlign: TextAlign.center,
                            softWrap: true,
                            maxLines: 2,
                          ),
                        SectionWidget(
                          text: 'car_features',
                          child: CarFeaturesListWidget(car: car),
                        ),
                        if ((settings.data?.showLicense ?? false))
                          SectionWidget(
                            text: 'order_conditions',
                            child: OrderConditionsListWidget(),
                          ),
                        OrderDeliveryFormWidget(),

                        ListTextFieldWidget(
                          inputs: createOrderProvider.orderInputs,
                        ),
                        SectionWidget(
                          text: 'paid_addons',
                          child: ReservationAddonsWidget(),
                        ),
                        if (context
                                .read<BranchSelectorProvider>()
                                .selectedEntity ==
                            null)
                          ListTextFieldWidget(
                            inputs: createOrderProvider.orderInputs2,
                          ),
                        if (!ProfileProvider.isLogin)
                          ListTextFieldWidget(
                            inputs: profileProvider.userInputs,
                          )
                        else if (auth.userEntity?.idCard == null &&
                            (settings.data?.showLicense ?? false)) ...[
                          UserLicenseWidget(),
                        ],

                        if (ProfileProvider.isLogin &&
                            context.read<SettingsProvider>().data!.showCoupon)
                          CouponWidget(carId: car.id),
                        if ((settings.data?.showLicense ?? false))
                          TermsFormWidget(),
                        SectionWidget(
                          text: 'payment',
                          borderRedius: 12.r,
                          child: CreateOrderPaymentWidget(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: car == null
          ? null
          : CustomBottomNavBarWidget(child: CarBottomNavBarWidget(car: car)),
    );
  }
}
