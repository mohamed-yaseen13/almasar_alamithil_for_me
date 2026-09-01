import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/dialog/success_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/duration_formatter.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/domain/usecases/order_use_cases.dart';
import 'package:almasar_alamithil/features/order/presentation/pages/order_details_page.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/rent_period_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderDetailsProvider extends ChangeNotifier {
  OrderEntity? data;

  Map<String, dynamic>? inputs;

  bool isError = false;

  final OrderUseCases useCase;
  OrderDetailsProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getUserReservationDetails(inputs!);
    result.fold(
      (l) {
        isError = true;
        showToast(l.message!);
      },
      (r) {
        data = r;
      },
    );
    notifyListeners();
  }

  void goToPage([Map<String, dynamic>? inputs]) async {
    this.inputs = inputs;
    refresh();
    navP(OrderDetailsPage());
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  void rebuild() {
    notifyListeners();
  }

  List<TextFieldModel> extendInputs = [];
  final formKey = GlobalKey<FormState>();

  double? subtotal;
  double? baseRental;
  double openKilometerTotal = 0;
  double childSeatTotal = 0;
  double addonsTotal = 0;
  double? tax;
  double? total;

  void calculatePrices() {
    if (rentPeriodProvider.selectedPeriod != null) {
      final duration = rentPeriodProvider.value() as int;
      baseRental = data!.car.finalPrice.toDouble() * duration;
      openKilometerTotal = data!.openKilometer
          ? data!.openKilometerPrice.toDouble() * duration
          : 0;
      childSeatTotal = data!.childSeat
          ? data!.childSeatPrice.toDouble() * duration
          : 0;
      addonsTotal = openKilometerTotal + childSeatTotal;
      subtotal = baseRental! + addonsTotal;

      final taxRate = Constants.globalContext()
          .read<SettingsProvider>()
          .data!
          .tax;
      tax = subtotal! * (taxRate / 100);

      total = subtotal! + tax!;
    }

    notifyListeners();
  }

  String get rentDuration {
    final value = rentPeriodProvider.value();
    return rentPeriodProvider.selectedPeriod != null&&data!=null
        ? "(${ArabicPeriodFormatter.format(data!.type, value)})"
        : '';
  }

  String get rentPriceString {
    return "${LanguageProvider.translate('car', 'rent_price')} $rentDuration";
  }

  TextStyle get style {
    return Constants.globalContext().text.bodyMedium!;
  }

  String getString(double value, {bool isDiscount = false}) {
    return "${isDiscount ? '-' : ''}${value.toStringAsFixed(2)} {currency}";
  }

  List<Map<String, dynamic>> get extendOrderList {
    return [
      {
        'text': rentPriceString,
        "value": getString(baseRental ?? 0),
        "style": style,
      },

      if (data?.openKilometer == true)
        {
          'text':
              '${LanguageProvider.translate('car', 'open_kilometer')} '
              '(${data!.openKilometerPrice.toStringAsFixed(2)} × ${rentPeriodProvider.value()})',
          "value": getString(openKilometerTotal),
          "style": style,
        },
      if (data?.childSeat == true)
        {
          'text':
              '${LanguageProvider.translate('car', 'child_seat')} '
              '(${data!.childSeatPrice.toStringAsFixed(2)} × ${rentPeriodProvider.value()})',
          "value": getString(childSeatTotal),
          "style": style,
        },
      if (addonsTotal > 0)
        {
          'text': LanguageProvider.translate('car', 'addons_total'),
          "value": getString(addonsTotal),
          "style": style,
        },

      {
        'text': LanguageProvider.translate('car', 'extension_subtotal'),
        "value": getString(subtotal ?? 0),
        "style": style,
      },

      {
        'text': LanguageProvider.translate('order', 'tax').replaceAll(
          '*num*',
          Constants.globalContext()
              .read<SettingsProvider>()
              .data!
              .tax
              .toString(),
        ),
        "value": getString(tax ?? 0),
        "style": style,
      },

      {
        'text': LanguageProvider.translate('car', 'total'),
        "value": getString(total ?? 0),
        "style": style.copyWith(fontSize: 16.sp, color: Color(0xFF1A1C1E)),
      },
    ];
  }

  final rentPeriodProvider = Constants.globalContext()
      .read<RentPeriodProvider>();

  void applyRate() {
    data!.rate = true;
    notifyListeners();
    navPop();
    successDialog();
  }
}
