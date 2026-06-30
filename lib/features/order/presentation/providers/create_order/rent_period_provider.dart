import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/models/drop_down_class.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/rent_period_entity.dart';
import 'package:flutter/material.dart';

class RentPeriodProvider extends ChangeNotifier
    implements DropDownClass<RentPeriodEntity> {
  RentPeriodEntity? selectedPeriod;

  List<RentPeriodEntity> periods = [
    RentPeriodEntity(value: 1, id: 0, name: 'day'),
    RentPeriodEntity(value: 2, id: 1, name: '2_day'),
    RentPeriodEntity(value: 3, id: 2, name: '3_day'),
    RentPeriodEntity(value: 4, id: 3, name: '4_day'),
    RentPeriodEntity(value: 5, id: 4, name: '5_day'),
    RentPeriodEntity(value: 7, id: 5, name: '7_day'),
    RentPeriodEntity(value: 10, id: 6, name: '10_day'),
    RentPeriodEntity(value: 13, id: 7, name: '13_day'),
    RentPeriodEntity(value: 15, id: 8, name: '15_day'),
    RentPeriodEntity(value: 20, id: 9, name: '20_day'),
    RentPeriodEntity(value: 23, id: 10, name: '23_day'),
    RentPeriodEntity(value: 25, id: 11, name: '25_day'),
    RentPeriodEntity(value: 28, id: 12, name: '28_day'),
    RentPeriodEntity(value: 30, id: 13, name: '30_day'),
  ];

  @override
  String displayedName() {
    return LanguageProvider.translate(
      'rent_periods',
      selectedPeriod?.name ?? '',
    );
  }

  @override
  String displayedOptionName(RentPeriodEntity type) {
    return LanguageProvider.translate('rent_periods', type.name);
  }

  @override
  Widget? displayedOptionWidget(RentPeriodEntity type) {
    return null;
  }

  @override
  Widget? displayedWidget() {
    return SvgWidget(svg: AppImages.dateIcon);
  }

  @override
  List<RentPeriodEntity>? list() {
    return periods;
  }

  @override
  Future<dynamic> onTap(RentPeriodEntity? data) async {
    selectedPeriod = data;
    notifyListeners();
  }

  @override
  bool require() {
    return true;
  }

  @override
  RentPeriodEntity? selected() {
    return selectedPeriod;
  }

  @override
  String? titleName() {
    return null;
  }

  @override
  value() {
    return selectedPeriod?.id;
  }
}
