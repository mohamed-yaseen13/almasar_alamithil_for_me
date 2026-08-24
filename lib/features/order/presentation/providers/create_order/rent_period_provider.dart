import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/duration_formatter.dart';
import 'package:almasar_alamithil/core/models/drop_down_class.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/rent_period_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../car/presentation/providers/car_details_provider.dart';

class RentPeriodProvider extends ChangeNotifier
    implements DropDownClass<RentPeriodEntity> {
  RentPeriodEntity? selectedPeriod;

  List<RentPeriodEntity> get periods => [
    RentPeriodEntity(value: 1, name: 'day'),
    RentPeriodEntity(value: 2, name: '2_day'),
    RentPeriodEntity(value: 3, name: '3_day'),
    RentPeriodEntity(value: 4, name: '4_day'),
    RentPeriodEntity(value: 5, name: '5_day'),
    RentPeriodEntity(value: 6, name: '6_day'),
    RentPeriodEntity(value: 7, name: '7_day'),
    RentPeriodEntity(value: 8, name: '8_day'),
    RentPeriodEntity(value: 9, name: '9_day'),
    RentPeriodEntity(value: 10, name: '10_day'),
    RentPeriodEntity(value: 11, name: '11_day'),
    RentPeriodEntity(value: 12, name: '12_day'),
    RentPeriodEntity(value: 13, name: '13_day'),
    RentPeriodEntity(value: 14, name: '14_day'),
    RentPeriodEntity(value: 15, name: '15_day'),
    RentPeriodEntity(value: 16, name: '16_day'),
    RentPeriodEntity(value: 17, name: '17_day'),
    RentPeriodEntity(value: 18, name: '18_day'),
    RentPeriodEntity(value: 19, name: '19_day'),
    RentPeriodEntity(value: 20, name: '20_day'),
    RentPeriodEntity(value: 21, name: '21_day'),
    RentPeriodEntity(value: 22, name: '22_day'),
    RentPeriodEntity(value: 23, name: '23_day'),
    RentPeriodEntity(value: 24, name: '24_day'),
    RentPeriodEntity(value: 25, name: '25_day'),
    RentPeriodEntity(value: 26, name: '26_day'),
    RentPeriodEntity(value: 27, name: '27_day'),
    RentPeriodEntity(value: 28, name: '28_day'),
    RentPeriodEntity(value: 29, name: '29_day'),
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
    final orderData = Constants.globalContext()
        .read<OrderDetailsProvider>()
        .data;
    final carType =
        orderData?.car.type ??
        Constants.globalContext().read<CarDetailsProvider>().data!.type;

    return carType == 'day' ? periods : periods2;
  }

  @override
  Future<dynamic> onTap(RentPeriodEntity? data) async {
    selectedPeriod = data;
    Constants.globalContext().read<CouponProvider>().clear();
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
    return ArabicPeriodFormatter.format(type, period.value);
  }
  @override
  bool isSame(RentPeriodEntity? first, RentPeriodEntity? second) {
    if (first == null || second == null) return first == second;

    return first.value == second.value;
  }
}
