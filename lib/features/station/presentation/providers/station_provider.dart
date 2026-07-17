import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:almasar_alamithil/features/station/domain/usecases/station_use_cases.dart';
import 'package:flutter/material.dart';

class StationProvider extends ChangeNotifier {
  List<StationEntity>? data;

  Map<dynamic, dynamic>? inputs;

  bool isError = false;

  final StationUseCases useCase;
  StationProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getStations();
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

  bool isAirport = true;

  List<StationEntity> get planesList =>
      data?.where((e) => e.type == 'airport').toList() ?? [];

  List<StationEntity> get stationsList =>
      data?.where((e) => e.type == 'station').toList() ?? [];

  void rebuild() {
    notifyListeners();
  }
}
