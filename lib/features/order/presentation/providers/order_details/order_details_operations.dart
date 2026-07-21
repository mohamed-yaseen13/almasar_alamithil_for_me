import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_audios.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/drop_down_dialog.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/dialog/success_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/audios.dart';
import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/text_form_field_validation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/rent_period_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/extend_order_bottom_sheet_widget.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/create_order_payment_methods_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/constants.dart';

extension OrderDetailsOperations on OrderDetailsProvider {
  void initExtendInputs() {
    extendInputs = [];
    extendInputs = [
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
          extendInputs
              .firstWhere((e) => e.key == 'rent_period')
              .controller
              .text = provider
              .displayedName();
          calculatePrices();
        },
        validator: (value) => validateRentPeriod(value),
      ),
    ];
  }

  void submit() async {
    String nameError = '';
    for (var element in extendInputs) {
      if (!formKey.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (!error.isNullOrEmpty()) {
          nameError = '$error\n';
        }
      }
    }
    await bottomSheetDialog(CreateOrderPaymentMethodsListWidget());

    if (Constants.globalContext()
            .read<PaymentMethodProvider>()
            .selectedEntity ==
        null) {
      return;
    }

    if (nameError.isEmpty) {
      Map<String, dynamic> data = {};
      data['reservation_id'] = this.data!.id;
      data['duration'] = rentPeriodProvider.value();
      data['sub_total'] = subtotal;
      data['tax'] = tax;
      data['total'] = total;
      await extendOrder(data);
    }

    if (nameError.isNotEmpty) {
      showToast(nameError.trim());
    }
  }

  Future<void> extendOrder(Map<String, dynamic> inputs) async {
    loading();
    final result = await useCase.extendReservation(inputs);
    navPopLoading();
    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        navPop();
        refresh();
        SoundService.play(AppAudios.paymentSuccess);
        successDialog(msg: "success_reservation_extend");
      },
    );
  }

  void extend() async {
    initExtendInputs();
    await bottomSheetDialog(ExtendOrderBottomSheetWidget());
  }
}
