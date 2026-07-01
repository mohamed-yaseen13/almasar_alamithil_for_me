import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddressWidget extends StatelessWidget {
  final AddressEntity entity;
  final bool readOnly;

  const AddressWidget({super.key, required this.entity, this.readOnly = false});

  @override
  Widget build(BuildContext context) {
    final addressSelectorProvider = context.watch<AddressSelectorProvider>();
    final isSelected = addressSelectorProvider.isSelected(entity);

    return GestureDetector(
      onTap: () {
        readOnly ? null : addressSelectorProvider.onSelect(entity);
      },
      child: Container(
        width: 342.w,
        height: 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? context.colors.primary : Colors.white,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgWidget(svg: entity.icon),
              SizedBox(width: 8.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    LanguageProvider.translate('address', entity.title),
                    style: context.text.bodyMedium,
                  ),
                  Text(
                    LanguageProvider.translate('address', entity.subTitle),
                    style: context.text.bodySmall,
                  ),
                ],
              ),
              Spacer(),
              SvgWidget(svg: AppImages.editIcon),
              SizedBox(width: 4.w),
              SvgWidget(svg: AppImages.deleteIcon),
            ],
          ),
        ),
      ),
    );
  }
}
