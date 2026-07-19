import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/validation_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_type_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/address_type_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddressTypeListWidget extends StatelessWidget {
  const AddressTypeListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final addressTypeProvider = context.watch<AddressTypeProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('address', 'address_type'),
          style: context.text.bodyMedium!.copyWith(color: Color(0xFF717171)),
        ),
        SizedBox(height: 12.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(addressTypeProvider.list.length, (index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: AddressTypeWidget(
                  entity: addressTypeProvider.list[index],
                ),
              );
            }),
          ),
        ),
        ValidationWidget(
          conditions: [
            {
              'value': addressTypeProvider.selectedEntity == null,
              "text": "address_name",
            },
          ],
        ),
      ],
    );
  }
}
