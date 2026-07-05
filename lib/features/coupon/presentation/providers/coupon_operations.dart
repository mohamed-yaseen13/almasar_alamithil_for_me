import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';

extension CouponOperations on CouponProvider {
  void initInputs() {
    // TODO onchange apply cancel function
    inputs = [
      TextFieldModel(
        key: 'coupon',
        controller: TextEditingController(),
        next: false,
        hint: LanguageProvider.translate('car', 'enter_coupon'),
        validator: (_) => null,
        // onChange: (_) {
        // couponIsApplied = false;
        // savedMoney = 0;
        // rebuild();
        // },
      ),
    ];
  }

  void applyCoupon() {
    if (inputs
        .firstWhere((e) => e.key == 'coupon')
        .controller
        .text
        .isNotEmpty) {
      couponIsApplied = true;
      savedMoney = 50;
      rebuild();
    }
  }

  void cancelCoupon() {
    couponIsApplied = false;
    savedMoney = 0;
    inputs.firstWhere((e) => e.key == 'coupon').controller.clear();
    rebuild();
  }
}
