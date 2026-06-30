import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/pages/car_page.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_operations.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_operations.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/search/presentation/pages/search_page.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

extension CarOperations on CarProvider {
  void goToSearchPage() {
    search = [
      TextFieldModel(
        key: 'search',
        controller: TextEditingController(),
        hint: LanguageProvider.translate('home', 'search'),
        next: false,
        validator: (value) {
          return null;
        },
        prefix: SvgWidget(svg: AppImages.searchIcon),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
      ),
    ];
    navP(SearchPage());
  }

  void goToCarPage(CarEntity car) {
    if (Constants.globalContext()
            .read<StationSelectorProvider>()
            .selectedEntity !=
        null) {
      Constants.globalContext().read<DeliveryProvider>().selectedEntity =
          Constants.globalContext().read<DeliveryProvider>().list[1];
    }
    Constants.globalContext().read<CreateOrderProvider>().initInputs();
    Constants.globalContext().read<ProfileProvider>().initInputsForCarPage();
    Constants.globalContext().read<CouponProvider>().initInputs();

    Constants.globalContext().read<CreateOrderProvider>().car = car;
    navP(CarPage(car: car));
  }
}
