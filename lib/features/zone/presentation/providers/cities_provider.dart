import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/models/drop_down_class.dart';
import 'package:almasar_alamithil/features/zone/presentation/providers/areas_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../domain/entities/city_entity.dart';
import '../../domain/usecases/zone_use_cases.dart';

class CitiesProvider extends ChangeNotifier
    implements DropDownClass<CityEntity> {
  List<CityEntity>? data;

  Map<dynamic, dynamic>? inputs;

  bool isError = false;

  final ZoneUseCases useCase;
  CitiesProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getCities();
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

  void goToPage([Map<String, dynamic>? inputs]) {}

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  void reset() => selectedCity = null;

  CityEntity? selectedCity;

  @override
  String displayedName() => selectedCity?.name ?? '';

  @override
  String displayedOptionName(CityEntity type) => type.name;

  @override
  Widget? displayedOptionWidget(CityEntity type) => null;

  @override
  Widget? displayedWidget() => null;

  @override
  List<CityEntity>? list() => data;

  @override
  Future<dynamic> onTap(CityEntity? data) async {
    selectedCity = data;
    Constants.globalContext().read<AreasProvider>()
      ..reset()
      ..goToPage({'city_id': data!.id})
      ..rebuild();
    notifyListeners();
  }

  @override
  bool require() => true;

  @override
  CityEntity? selected() => selectedCity;

  @override
  String? titleName() => null;

  @override
  value() => selectedCity?.id;
  @override
  bool isSame(CityEntity? first, CityEntity? second) {
    if (first == null || second == null) return first == second;

    return first.id == second.id;
  }
}
