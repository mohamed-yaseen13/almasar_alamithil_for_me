import 'package:almasar_alamithil/core/models/drop_down_class.dart';
import 'package:flutter/material.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../domain/entities/area_entity.dart';
import '../../domain/usecases/zone_use_cases.dart';

class AreasProvider extends ChangeNotifier
    implements DropDownClass<AreaEntity> {
  List<AreaEntity>? data;

  Map<String, dynamic>? inputs;

  bool isError = false;

  final ZoneUseCases useCase;
  AreasProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getAreas(inputs ?? {});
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
  }

  void goToPage([Map<String, dynamic>? inputs]) {
    this.inputs = inputs;
    refresh();
  }

  void rebuild() => notifyListeners();

  void reset() => selectedArea = null;

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  AreaEntity? selectedArea;

  @override
  String displayedName() => selectedArea?.name ?? '';

  @override
  String displayedOptionName(AreaEntity type) => type.name;

  @override
  Widget? displayedOptionWidget(AreaEntity type) => null;

  @override
  Widget? displayedWidget() => null;

  @override
  List<AreaEntity>? list() => data;

  @override
  Future<dynamic> onTap(AreaEntity? data) async {
    selectedArea = data;
    notifyListeners();
  }

  @override
  bool require() => true;

  @override
  AreaEntity? selected() => selectedArea;

  @override
  String? titleName() => null;

  @override
  value() => selectedArea?.id;
  @override
  bool isSame(AreaEntity? first, AreaEntity? second) {
    if (first == null || second == null) return first == second;

    return first.id == second.id;
  }
}
