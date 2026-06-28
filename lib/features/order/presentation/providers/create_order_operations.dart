import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/drop_down_dialog.dart';
import 'package:almasar_alamithil/core/dialog/pick_date_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/rent_period_provider.dart';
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
    ];
  }

  void toggleAcceptTerms() {
    isAcceptTerms = !isAcceptTerms;
    rebuild();
  }
}
