import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/otp/otp_bottom_sheet_widget.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_summary_page/order_summary_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_summary/order_summary_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/create_order/create_order_payment_methods_list_widget.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/constants.dart';

extension CreateOrderSubmitOperations on CreateOrderProvider {
  void submitCreatingOrder() async {
    final deliveryProvider = Constants.globalContext().read<DeliveryProvider>();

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

    final orderSummaryProvider = Constants.globalContext()
        .read<OrderSummaryProvider>();

    final paymentProvider = Constants.globalContext().read<PaymentProvider>();

    String nameError = '';
    // delivery method
    if (addressSelectorProvider.selectedEntity == null &&
        branchSelectorProvider.selectedEntity == null &&
        !DeliveryProvider.isStationSelected) {
      nameError +=
          '${LanguageProvider.translate('validation', 'delivery_method_required')}\n';
    }

    for (var element in orderInputs) {
      if (!formKey.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (!error.isNullOrEmpty()) {
          nameError = '$error\n';
        }
      }
    }

    // login if is not logged in

    if (profileProvider.userEntity == null) {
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
        await showModalBottomSheet(
          context: Constants.globalContext(),
          isScrollControlled: true,
          builder: (bottomSheetContext) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
              ),
              child: OtpBottomSheetWidget(),
            );
          },
        );
      }
      if (!ProfileProvider.isLogin) {
        return;
      }
      await showModalBottomSheet(
        context: Constants.globalContext(),
        isScrollControlled: true,
        builder: (bottomSheetContext) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
            ),
            child: CreateOrderPaymentMethodsListWidget(),
          );
        },
      );

      if (paymentMethodProvider.selectedEntity == null) {
        return;
      }
      // create order summary entity
      orderSummaryProvider.order = OrderSummaryEntity(
        car: car,
        location: deliveryProvider.selectedEntity?.id == 0
            ? LanguageProvider.translate(
                'address',
                addressSelectorProvider.selectedEntity!.subTitle,
              )
            : LanguageProvider.translate(
                'home',
                stationSelectorProvider.selectedEntity!.name,
              ),
        isAddress: deliveryProvider.selectedEntity?.id == 0,
        deliveryTime: deliveryTime!,
        rentDateFrom: convertDateToStringDMMMY(deliveryDate!),
        rentDateTo: convertDateToStringDMMMY(deliveryDate!), // to be updated
        rentPeriod: orderInputs
            .firstWhere((e) => e.key == 'rent_period')
            .controller
            .text,
        paymentMethod: paymentMethodProvider.selectedEntity!,
        payment: paymentProvider.payment,
      );
      orderSummaryProvider.goTo(car);
    }

    if (nameError.isNotEmpty) {
      showToast(nameError.trim());
    }
  }
}
