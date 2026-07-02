import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/drop_down_dialog.dart';
import 'package:almasar_alamithil/core/dialog/pick_date_dialog.dart';
import 'package:almasar_alamithil/core/dialog/pick_time_dialog.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/core/helper_function/text_form_field_validation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_summary_page/order_summary_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_summary/order_summary_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/rent_period_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/create_order/create_order_payment_methods_list_widget.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

extension CreateOrderOperations on CreateOrderProvider {
  void initInputs() {
    orderInputs = [
      TextFieldModel(
        key: 'delivery_date',
        controller: TextEditingController(),
        readOnly: true,
        title: Text(
          LanguageProvider.translate('car', 'delivery_date'),
          style: Constants.globalContext().text.titleMedium,
        ),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.dateIcon),
        ),
        onTap: () async {
          final value = await pickDate();
          if (value == null) return;
          deliveryDate = convertStringToDateTime(value);
          if (deliveryDate != null) {
            orderInputs
                .firstWhere((e) => e.key == 'delivery_date')
                .controller
                .text = convertDateToStringYMD2(
              deliveryDate!,
            );
            rebuild();
          }
        },
        validator: (value) => validateDeliveryDate(value),
      ),
      TextFieldModel(
        key: 'rent_period',
        controller: TextEditingController(),
        readOnly: true,
        title: Text(
          LanguageProvider.translate('car', 'rent_period'),
          style: Constants.globalContext().text.titleMedium,
        ),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.dateIcon),
        ),
        onTap: () async {
          var provider = Constants.globalContext().read<RentPeriodProvider>();
          await showDropDownDialog(provider);
          orderInputs
              .firstWhere((e) => e.key == 'rent_period')
              .controller
              .text = provider
              .displayedName();
          rebuild();
        },
        validator: (value) => validateRentPeriod(value),
      ),
      TextFieldModel(
        key: 'delivery_time',
        controller: TextEditingController(),
        readOnly: true,
        title: Text(
          LanguageProvider.translate('car', 'delivery_time'),
          style: Constants.globalContext().text.titleMedium,
        ),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.timeIcon),
        ),
        onTap: () async {
          final result = await pickTime();
          if (result == null) return;
          deliveryTime = convertStringToTime(result);
          orderInputs
                  .firstWhere((e) => e.key == 'delivery_time')
                  .controller
                  .text =
              deliveryTime!;
          rebuild();
        },
        validator: (value) => validateDeliveryTime(value),
      ),
    ];
  }

  void toggleAcceptTerms() {
    isAcceptTerms = !isAcceptTerms;
    rebuild();
  }

  void submitCreatingOrder() async {
    final deliveryProvider = Constants.globalContext().read<DeliveryProvider>();
    final addressSelectorProvider = Constants.globalContext()
        .read<AddressSelectorProvider>();
    final stationSelectorProvider = Constants.globalContext()
        .read<StationSelectorProvider>();
    final profileProvider = Constants.globalContext().read<ProfileProvider>();
    final otpProvider = Constants.globalContext().read<OtpProvider>();
    final paymentMethodProvider = Constants.globalContext()
        .read<PaymentMethodProvider>();
    final orderSummaryProvider = Constants.globalContext()
        .read<OrderSummaryProvider>();
    final paymentProvider = Constants.globalContext().read<PaymentProvider>();

    String nameError = '';
    // delivery method
    if (deliveryProvider.selectedEntity == null ||
        (deliveryProvider.selectedEntity?.id == 0 &&
            addressSelectorProvider.selectedEntity == null) ||
        (deliveryProvider.selectedEntity?.id == 1 &&
            stationSelectorProvider.selectedEntity == null)) {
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
        if (!profileProvider.formKey.currentState!.validate()) {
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
      if (paymentMethodProvider.selectedEntity == null) {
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
      }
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
      if (profileProvider.userEntity == null) {
        otpProvider.isOrder = true;
        otpProvider.goTo(
          profileProvider.userInputs
              .firstWhere((e) => e.key == 'phone')
              .controller
              .text,
          car: car,
        );
      } else {
        orderSummaryProvider.goTo(car);
      }
    }
    if (nameError.isNotEmpty) {
      showToast(nameError.trim());
    }
  }
}
