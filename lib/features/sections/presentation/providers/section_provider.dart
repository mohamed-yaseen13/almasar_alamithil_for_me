import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/sections/domain/entities/section_entity.dart';
import 'package:almasar_alamithil/features/sections/domain/usecases/section_use_case.dart';
import 'package:flutter/material.dart';

class SectionProvider extends ChangeNotifier {
  List<SectionEntity>? data;

  Map<dynamic, dynamic>? inputs;

  bool isError = false;

  final SectionUseCases useCase;
  SectionProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getSections();
    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        data ??= [];
        data!.addAll(r);
      },
    );
    notifyListeners();
  }

  void goToPage([Map<String, dynamic>? inputs]) {}

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  List<CarEntity> get economyCars =>
      data
          ?.firstWhere(
            (e) => e.name == 'اقتصادية',
            orElse: () => SectionEntity(id: -1, name: '', cars: []),
          )
          .cars ??
      [];
}
