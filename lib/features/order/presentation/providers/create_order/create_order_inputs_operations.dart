import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/drop_down_dialog.dart';
import 'package:almasar_alamithil/core/dialog/pick_date_dialog.dart';
import 'package:almasar_alamithil/core/dialog/pick_time_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/helper_function/text_form_field_validation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_operations.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/rent_period_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

extension CreateOrderOperations on CreateOrderProvider {
  void initInputs() {
    reset();
    orderInputs = [
      TextFieldModel(
        key: 'delivery_date',
        controller: TextEditingController(),
        readOnly: true,
        title: Text(
          LanguageProvider.translate('car', 'delivery_date'),
          style: Constants.globalContext().text.titleMedium,
        ),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.dateIcon),
        ),
        onTap: () async {
          final value = await selectDate(
            initialDate: deliveryDate,
            firstDate: DateTime.now(),
          );
          if (value == null) return;
          deliveryDate = value;
          orderInputs
              .firstWhere((e) => e.key == 'delivery_date')
              .controller
              .text = convertDateToStringYMD2(
            deliveryDate!,
          );
          rebuild();
        },
        validator: (value) => validateDeliveryDate(value),
      ),
      TextFieldModel(
        key: 'rent_period',
        controller: TextEditingController(),
        readOnly: true,
        title: Text(
          LanguageProvider.translate('car', 'rent_period'),
          style: Constants.globalContext().text.titleMedium,
        ),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.dateIcon),
        ),
        onTap: () async {
          var provider = Constants.globalContext().read<RentPeriodProvider>();
          await showDropDownDialog(provider);
          orderInputs
              .firstWhere((e) => e.key == 'rent_period')
              .controller
              .text = provider
              .displayedName();
          if (couponProvider.data != null) {
            await couponProvider.applyCoupon(
              Constants.globalContext().read<CarDetailsProvider>().data!.id,
            );
          } else {
            calculatePrices();
          }
        },
        validator: (value) => validateRentPeriod(value),
      ),
    ];
    orderInputs2 = [
      TextFieldModel(
        key: 'delivery_time',
        controller: TextEditingController(),
        readOnly: true,
        title: Text(
          LanguageProvider.translate('car', 'delivery_time'),
          style: Constants.globalContext().text.titleMedium,
        ),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.timeIcon),
        ),
        onTap: () async {
          final result = await selectTime(time: deliveryTimeRaw);
          if (result == null) return;
          deliveryTimeRaw = result;
          deliveryTime = convertStringToTime(result);
          orderInputs2
                  .firstWhere((e) => e.key == 'delivery_time')
                  .controller
                  .text =
              deliveryTime!;
          rebuild();
        },
        validator: (value) => validateDeliveryTime(value),
      ),
    ];
  }

  void reset() {
    isAcceptTerms = false;
    deliveryDate = null;
    deliveryTime = null;
    deliveryTimeRaw = null;
    Constants.globalContext().read<RentPeriodProvider>().reset();
    subtotal = 0;
    baseRental = 0;
    openKilometer = false;
    childSeat = false;
    openKilometerTotal = 0;
    childSeatTotal = 0;
    addonsTotal = 0;
    discount = 0;
    tax = 0;
    total = 0;
    totalPerDay = 0;
  }

  void toggleAcceptTerms() {
    isAcceptTerms = !isAcceptTerms;
    rebuild();
  }

  Future<void> toggleOpenKilometer() async {
    openKilometer = !openKilometer;
    await _refreshCouponOrPrices();
  }

  Future<void> toggleChildSeat() async {
    childSeat = !childSeat;
    await _refreshCouponOrPrices();
  }

  Future<void> _refreshCouponOrPrices() async {
    if (couponProvider.data != null) {
      await couponProvider.applyCoupon(
        Constants.globalContext().read<CarDetailsProvider>().data!.id,
      );
    } else {
      calculatePrices();
    }
  }
}
