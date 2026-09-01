import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../order/presentation/providers/create_order/rent_period_provider.dart';

extension CouponOperations on CouponProvider {
  void initInputs() {
    reset();
    inputs = [
      TextFieldModel(
        key: 'coupon',
        controller: TextEditingController(),
        next: false,
        hint: LanguageProvider.translate('car', 'enter_coupon'),
        validator: (_) => null,
        onChange: (_) => clear,
      ),
    ];
    rebuild();
  }

  void reset() {
    inputs = [];
    data = null;
  }

  Future<void> applyCoupon(int carId) async {
    var provider = Constants.globalContext().read<RentPeriodProvider>();
    var orderProvider = Constants.globalContext().read<CreateOrderProvider>();
    String coupon = inputs.firstWhere((e) => e.key == 'coupon').controller.text;
    if (coupon.isNotEmpty) {
      params = {...?params, 'coupon': coupon, "car_id": carId};
      params!['duration'] = provider.value();
      params!['open_kilometer'] = orderProvider.openKilometer ? 1 : 0;
      params!['child_seat'] = orderProvider.childSeat ? 1 : 0;
      await refresh();
      Constants.globalContext().read<CreateOrderProvider>().calculatePrices();
    }
  }

  void cancelCoupon() {
    inputs.firstWhere((e) => e.key == 'coupon').controller.clear();
    clear();
  }
}
