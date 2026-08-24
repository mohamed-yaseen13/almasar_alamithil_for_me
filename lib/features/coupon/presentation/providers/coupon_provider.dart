import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/coupon/domain/entities/coupon_entity.dart';
import 'package:almasar_alamithil/features/coupon/domain/usecases/coupon_use_cases.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';

class CouponProvider extends ChangeNotifier {
  List<TextFieldModel> inputs = [];

  CouponEntity? data;

  Map<String, dynamic>? params;

  bool isError = false;

  final CouponUseCases useCase;
  CouponProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getCoupon(params!);
    result.fold(
      (l) {
        isError = true;
        showToast(l.message??LanguageProvider.translate('order', 'invalid_coupon'));
      },
      (r) {
        data = r;
      },
    );
    notifyListeners();
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }
  void rebuild() {
    notifyListeners();
  }
}
