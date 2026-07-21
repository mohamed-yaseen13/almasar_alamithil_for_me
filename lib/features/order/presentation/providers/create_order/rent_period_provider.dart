import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/models/drop_down_class.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/rent_period_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../car/domain/entities/car_entity.dart';
import '../../../../car/presentation/providers/car_details_provider.dart';

class RentPeriodProvider extends ChangeNotifier
    implements DropDownClass<RentPeriodEntity> {
  RentPeriodEntity? selectedPeriod;

  List<RentPeriodEntity> periods = [
    RentPeriodEntity(value: 1, name: 'day'),
    RentPeriodEntity(value: 2, name: '2_day'),
    RentPeriodEntity(value: 3, name: '3_day'),
    RentPeriodEntity(value: 4, name: '4_day'),
    RentPeriodEntity(value: 5, name: '5_day'),
    RentPeriodEntity(value: 7, name: '7_day'),
    RentPeriodEntity(value: 10, name: '10_day'),
    RentPeriodEntity(value: 13, name: '13_day'),
    RentPeriodEntity(value: 15, name: '15_day'),
    RentPeriodEntity(value: 20, name: '20_day'),
    RentPeriodEntity(value: 23, name: '23_day'),
    RentPeriodEntity(value: 25, name: '25_day'),
    RentPeriodEntity(value: 28, name: '28_day'),
    RentPeriodEntity(value: 30, name: '30_day'),
  ];

  List<RentPeriodEntity> periods2 = [
    RentPeriodEntity(value: 1, name: 'month'),
    RentPeriodEntity(value: 2, name: '2_month'),
    RentPeriodEntity(value: 3, name: '3_month'),
  ];

  @override
  String displayedName() {
    if (selectedPeriod == null) return '';
    return _translatePeriod(selectedPeriod!);
  }

  @override
  String displayedOptionName(RentPeriodEntity type) {
    return _translatePeriod(type);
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
    if (Constants.globalContext().read<OrderDetailsProvider>().data == null) {
      CarEntity car = Constants.globalContext()
          .read<CarDetailsProvider>()
          .data!;
      return car.type == 'day' ? periods : periods2;
    } else {
      return Constants.globalContext()
                  .read<OrderDetailsProvider>()
                  .data!
                  .car
                  .type ==
              'day'
          ? periods
          : periods2;
    }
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
    return selectedPeriod?.value;
  }

  void reset() {
    selectedPeriod = null;
  }

  String _translatePeriod(RentPeriodEntity period) {
    final type = period.name.contains('month') ? 'month' : 'day';
    final duration = period.value;

    final form = duration == 1
        ? 'singular'
        : duration == 2
        ? 'dual'
        : 'plural';

    final word = LanguageProvider.translate('rent_periods', '${type}_$form');

    return duration <= 2 ? word : '$duration $word';
  }
}
