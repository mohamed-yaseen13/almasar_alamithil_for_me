import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/domain/usecases/car_use_cases.dart';
import 'package:flutter/material.dart';

class HomeCarProvider extends ChangeNotifier {
  List<CarEntity>? data;

  Map<String, dynamic>? inputs;

  bool isError = false;

  final CarUseCases useCase;
  HomeCarProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getCars({'page': 1, "type": 'day'});
    result.fold(
      (l) {
        isError = true;
        showToast(l.message!);
      },
      (r) {
        data ??= [];
        data!.addAll(r);
      },
    );
    notifyListeners();
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }
}
