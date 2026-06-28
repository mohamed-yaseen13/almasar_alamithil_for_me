import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/drop_down_dialog.dart';
import 'package:almasar_alamithil/core/dialog/pick_date_dialog.dart';
import 'package:almasar_alamithil/core/dialog/pick_time_dialog.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/rent_period_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/payment_methods_list_widget.dart';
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
          deliveryTime = await pickTime();
          if (deliveryTime == null) return;
          orderInputs
                  .firstWhere((e) => e.key == 'delivery_time')
                  .controller
                  .text =
              deliveryTime!;
          rebuild();
        },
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
    final orderDetailsProvider = Constants.globalContext()
        .read<OrderDetailsProvider>();
    final rentPeriodProvider = Constants.globalContext()
        .read<RentPeriodProvider>();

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

    // delivery date
    if (deliveryDate == null) {
      nameError +=
          '${LanguageProvider.translate('validation', "delivery_date_required")}\n';
    }

    // rent period
    if (rentPeriodProvider.selectedPeriod == null) {
      nameError +=
          '${LanguageProvider.translate('validation', 'rent_period_required')}\n';
    }

    // delivery time
    if (deliveryTime == null) {
      nameError +=
          '${LanguageProvider.translate('validation', 'delivery_time_required')}\n';
    }

    // login in not logged in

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
            return PaymentMethodsListWidget();
          },
        );
      }
      if (profileProvider.userEntity == null) {
        otpProvider.isOrder = true;
        otpProvider.goTo(
          profileProvider.userInputs
              .firstWhere((e) => e.key == 'phone')
              .controller
              .text,
        );
      } else {
        orderDetailsProvider.goTo();
      }
    }
    if (nameError.isNotEmpty) {
      showToast(nameError.trim());
    }
  }
}
