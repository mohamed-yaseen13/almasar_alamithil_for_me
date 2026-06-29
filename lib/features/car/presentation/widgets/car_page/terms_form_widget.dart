import 'package:almasar_alamithil/core/widgets/validation_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/section_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/car_page/terms_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class TermsFormWidget extends StatelessWidget {
  const TermsFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final createOrderProvider = context.read<CreateOrderProvider>();

    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionWidget(
            text: 'accept_terms',
            borderRedius: 12.r,
            height: 78.h,
            child: TermsWidget(),
          ),
          SizedBox(height: 8.h),
          ValidationWidget(
            conditions: [
              {
                'value': createOrderProvider.isAcceptTerms == false,
                'text': "must_accept_terms",
              },
            ],
          ),
        ],
      ),
    );
  }
}
