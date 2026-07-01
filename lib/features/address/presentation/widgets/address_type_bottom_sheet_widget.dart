import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_operations.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddressTypeBottomSheetWidget extends StatelessWidget {
  const AddressTypeBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final addressProvider = context.watch<AddressProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Form(
            key: addressProvider.formKey2,
            child: ListTextFieldWidget(inputs: addressProvider.addressInputs3),
          ),
          SizedBox(height: 12.h),
          ButtonWidget(
            onTap: () {
              addressProvider.addAddressType();
            },
            text: 'save2',
          ),
        ],
      ),
    );
  }
}
