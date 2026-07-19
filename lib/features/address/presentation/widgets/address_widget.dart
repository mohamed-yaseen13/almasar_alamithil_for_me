import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/dialog/confirm_dialog.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_submit_operations.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddressWidget extends StatelessWidget {
  final AddressEntity entity;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool readOnly;

  const AddressWidget({
    super.key,
    required this.entity,
    this.onTap,
    this.isSelected = false,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 342.w,
        height: 60.h,
        decoration: BoxDecoration(
          color: Color(0xFFF9FAFB),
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    LanguageProvider.translate('address', entity.addressName),
                    style: context.text.bodyMedium,
                  ),
                  Text(
                    LanguageProvider.translate('address', entity.streetName),
                    style: context.text.bodySmall,
                  ),
                ],
              ),
              Spacer(),
              InkWell(
                onTap: readOnly
                    ? () {}
                    : () {
                        context.read<AddressProvider>().isEdit = true;
                        context.read<AddressProvider>().goToAddAddressPage(
                          address: entity,
                        );
                      },
                child: SvgWidget(svg: AppImages.editIcon),
              ),
              SizedBox(width: 18.w),
              InkWell(
                onTap: readOnly
                    ? () {}
                    : () async {
                        confirmDialog(
                          title: LanguageProvider.translate(
                            'address',
                            'delete_address',
                          ),
                          confirm: LanguageProvider.translate(
                            'address',
                            'confirm_delete_address',
                          ),
                          confirmTap: () {
                            context.read<AddressProvider>().deleteAddress(
                              entity.id,
                            );
                          },
                        );
                      },
                child: SvgWidget(svg: AppImages.deleteIcon),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
