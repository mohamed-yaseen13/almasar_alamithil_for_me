import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/otp/otp_bottom_sheet_widget.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_summary/order_summary_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/create_order_payment_methods_list_widget.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/constants.dart';

extension CreateOrderSubmitOperations on CreateOrderProvider {
  void submitCreatingOrder() async {
    final addressSelectorProvider = Constants.globalContext()
        .read<AddressSelectorProvider>();
    final stationSelectorProvider = Constants.globalContext()
        .read<StationSelectorProvider>();
    final branchSelectorProvider = Constants.globalContext()
        .read<BranchSelectorProvider>();

    final profileProvider = Constants.globalContext().read<ProfileProvider>();

    final otpProvider = Constants.globalContext().read<OtpProvider>();

    final paymentMethodProvider = Constants.globalContext()
        .read<PaymentMethodProvider>();

    String nameError = '';

    // delivery method
    if (addressSelectorProvider.selectedEntity == null &&
        branchSelectorProvider.selectedEntity == null &&
        !DeliveryProvider.isStationSelected) {
      nameError +=
          '${LanguageProvider.translate('validation', 'delivery_method_required')}\n';
    }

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

    // accept terms
    if (isAcceptTerms == false) {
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
      await bottomSheetDialog(CreateOrderPaymentMethodsListWidget());

      if (paymentMethodProvider.selectedEntity == null) {
        return;
      }
      // create order
      Map<String, dynamic> data = {};
      data['car_id'] = car.id;
      data['address_id'] = addressSelectorProvider.selectedEntity?.id;
      data['branch_id'] = branchSelectorProvider.selectedEntity?.id;
      data['station_id'] = stationSelectorProvider.selectedEntity?.id;
      data['date'] = convertDateToStringYMD(deliveryDate!);
      data['time'] = deliveryTimeRaw;
      data['duration'] = rentPeriodProvider.value();
      data['user_id'] = profileProvider.userEntity!.id;
      data['coupon'] = couponProvider.data?.coupon;
      data['discount'] = couponProvider.data?.discount ?? 0;
      data['sub_total'] = subtotal;
      data['tax'] = tax;
      data['total'] = total;
      data['payment_method'] = paymentMethodProvider.selectedEntity?.name;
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
      (r) {
        Constants.globalContext().read<OrderSummaryProvider>().goToPage({
          "reservation_id": r,
        });
      },
    );
  }
}
