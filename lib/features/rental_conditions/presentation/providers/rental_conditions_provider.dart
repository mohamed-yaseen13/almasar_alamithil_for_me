import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/rental_condition_entity.dart';
import '../../domain/usecases/rental_condition_use_cases.dart';

class RentalConditionsProvider extends ChangeNotifier {
  List<RentalConditionEntity>? data;
  final RentalConditionUseCases useCase;
  RentalConditionsProvider(this.useCase);

  void clear() {
    data = null;
    notifyListeners();
  }

  Future<void> getData() async {
    final result = await useCase.getRentalConditions();
    result.fold(
      (error) => showToast(error.message!),
      (conditions) => data = conditions,
    );
    notifyListeners();
  }

  Future<void> refresh() async {
    clear();
    await getData();
  }
}
