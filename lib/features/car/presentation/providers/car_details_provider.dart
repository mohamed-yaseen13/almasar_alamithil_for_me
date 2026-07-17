import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/domain/usecases/car_use_cases.dart';
import 'package:almasar_alamithil/features/car/presentation/pages/car_page.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_operations.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_inputs_operations.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider_operations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarDetailsProvider extends ChangeNotifier {
  CarEntity? data;

  Map<String, dynamic>? inputs;

  bool isError = false;

  final CarUseCases useCase;
  CarDetailsProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getCarDetails(inputs!);
    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        data = r;
      },
    );
  }

  void goToPage([Map<String, dynamic>? inputs]) async {
    this.inputs = inputs;
    await refresh();
    Constants.globalContext().read<DeliveryProvider>().reset();
    Constants.globalContext().read<CreateOrderProvider>().initInputs();
    Constants.globalContext().read<ProfileProvider>().initInputsForCarPage();
    Constants.globalContext().read<CouponProvider>().initInputs();
    Constants.globalContext().read<CreateOrderProvider>().car = data!;
    navP(CarPage(car: data!));
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }
}
