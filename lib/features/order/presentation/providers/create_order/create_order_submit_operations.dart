import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/dialog/success_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/widgets/payment_online_page.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/otp/otp_bottom_sheet_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_summary/order_summary_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/create_order_payment_methods_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/constants.dart';
import '../../../../../injection_container.dart';
import '../../../../car/presentation/providers/car_details_provider.dart';
import '../../../../payment/presentation/providers/apple_pay.dart';
import '../../../../settings/presentation/providers/settings_provider.dart';

extension CreateOrderSubmitOperations on CreateOrderProvider {
  void submitCreatingOrder() async {
    String nameError = '';

    // delivery method
    // if (addressSelectorProvider.selectedEntity == null &&
    //     branchSelectorProvider.selectedEntity == null &&
    //     !DeliveryProvider.isStationSelected) {
    //   nameError +=
    //       '${LanguageProvider.translate('validation', 'delivery_method_required')}\n';
    // }

    // order inputs (data, duration, time)
    for (var element in orderInputs) {
      if (!formKey.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (!error.isNullOrEmpty()) {
          nameError = '$error\n';
        }
      }
    }

    // login if is not logged in
    if (!ProfileProvider.isLogin) {
      for (var element in profileProvider.userInputs) {
        if (!formKey.currentState!.validate()) {
          String? error = element.validator!(element.controller.text);
          if (error != null && error.isNotEmpty) {
            nameError += '$error\n';
          }
        }
      }
    }
    final settings = Constants.globalContext().read<SettingsProvider>();
    // accept terms
    if (isAcceptTerms == false && (settings.data?.showLicense ?? false)) {
      nameError +=
          '${LanguageProvider.translate('validation', 'must_accept_terms')}\n';
    }

    if (nameError.isEmpty) {
      if (!ProfileProvider.isLogin) {
        otpProvider.isOrder = true;
        otpProvider.initOtp(
          profileProvider.userInputs
              .firstWhere((e) => e.key == 'phone')
              .controller
              .text,
        );
        await bottomSheetDialog(OtpBottomSheetWidget());
        return;
      }
      if (!ProfileProvider.isLogin) {
        return;
      }
      var value = await bottomSheetDialog(
        CreateOrderPaymentMethodsListWidget(),
      );

      if (paymentMethodProvider.selectedEntity == null || value != true) {
        return;
      }
      var car = Constants.globalContext().read<CarDetailsProvider>();
      // create order
      Map<String, dynamic> data = {};
      data['car_id'] = car.data!.id;
      data['address_id'] = addressSelectorProvider.selectedEntity?.id;
      data['branch_id'] = branchSelectorProvider.selectedEntity?.id;
      data['station_id'] = stationSelectorProvider.selectedEntity?.id;
      if (branchSelectorProvider.selectedEntity == null &&
          !car.isStation &&
          car.latLng != null) {
        data['lat'] = car.latLng!.latitude;
        data['lng'] = car.latLng!.longitude;
      }
      data['date'] = convertDateToStringYMD(deliveryDate!);
      data['time'] = deliveryTimeRaw;
      data['duration'] = rentPeriodProvider.value();
      data['user_id'] = profileProvider.userEntity!.id;
      data['coupon'] = couponProvider.data?.coupon;
      data['sub_total'] = subtotal;
      data['discount'] = couponProvider.data?.discount ?? 0;
      data['open_kilometer'] = openKilometer ? 1 : 0;
      data['child_seat'] = childSeat ? 1 : 0;
      if (deliveryCost != null && deliveryCost! > 0) {
        data['delivery_cost'] = deliveryCost;
      }
      if (profileProvider.idCard != null) {
        data['id_card'] = await MultipartFile.fromFile(
          profileProvider.idCard!.path,
          filename: profileProvider.idCard!.name,
        );
      }
      data['tax'] = tax;
      data['total'] = total;
      data['payment_method'] = paymentMethodProvider.selectedEntity?.key;
      await createOrder(data);
    }

    if (nameError.isNotEmpty) {
      showToast(nameError.trim());
    }
  }

  Future<void> createOrder(Map<String, dynamic> inputs) async {
    loading();
    final result = await useCase.createOrder(inputs);
    navPopLoading();
    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) async {
        if ([
          'mada',
          'tabby',
          'tamara',
          'stc',
          'card',
        ].contains(inputs['payment_method'])) {
          navP(
            PaymentOnlinePage(
              url:
                  'payment_tap/${inputs['total']}/reservation_$r?payment_type=${inputs['payment_method']}',
            ),
            then: (val) async {
              if (val == 'paid') {
                successCreateOrder(r);
              } else if (val == 'filed') {
                // remove reservation
                useCase.removeReservation({'reservation_id': r});
                showToast(LanguageProvider.translate('error', 'error'));
              } else {
                useCase.removeReservation({'reservation_id': r});
              }
            },
          );
        } else if (['apple'].contains(inputs['payment_method'])) {
          bool check = await ApplePay(sl()).onApplePayPressed(
            inputs['total'],
            'reservation_$r',
            reservationId: r,
          );
          if (check) {
            successCreateOrder(r);
          } else {
            useCase.removeReservation({'reservation_id': r});
          }
        } else {
          successCreateOrder(r);
        }
      },
    );
  }

  void successCreateOrder(int id) {
    profileProvider.getProfile();
    successDialog(
      msg: "success_reservation",
      then: () {
        Constants.globalContext().read<OrderSummaryProvider>().goToPage({
          "reservation_id": id,
        });
      },
    );
  }
}
