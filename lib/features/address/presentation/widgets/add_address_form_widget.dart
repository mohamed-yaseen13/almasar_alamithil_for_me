import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/address_map_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/address_type_list_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/zone_drop_down_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddAddressFormWidget extends StatelessWidget {
  const AddAddressFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final addressProvider = context.watch<AddressProvider>();
    return Form(
      key: addressProvider.formKey,
      child: Column(
        spacing: 24.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AddressMapWidget(),
          ZoneDropDownWidget(),
          ListTextFieldWidget(
            inputs: addressProvider.addressInputs1,
            color: Color(0xFFF9FAFB),
            borderColor: Color(0xFFF9FAFB),
          ),
          AddressTypeListWidget(),
          ListTextFieldWidget(inputs: addressProvider.addressInputs2),
        ],
      ),
    );
  }
}
