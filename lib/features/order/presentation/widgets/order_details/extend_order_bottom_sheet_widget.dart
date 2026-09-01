import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/section_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_operations.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/widgets/extend_order_payment_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ExtendOrderBottomSheetWidget extends StatelessWidget {
  const ExtendOrderBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrderDetailsProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: SingleChildScrollView(
        child: Column(
          spacing: 24.h,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: provider.formKey,
              child: ListTextFieldWidget(inputs: provider.extendInputs),
            ),
            SectionWidget(
              text: 'payment',
              borderRedius: 12.r,
              // height: 180.h,
              child: ExtendOrderPaymentWidget(),
            ),
            ButtonWidget(
              onTap: () {
                provider.submit();
              },
              text: 'add_time',
            ),
          ],
        ),
      ),
    );
  }
}
