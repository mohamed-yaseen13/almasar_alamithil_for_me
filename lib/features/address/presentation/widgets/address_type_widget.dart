import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_type_entity.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_type_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/address_type_bottom_sheet_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddressTypeWidget extends StatelessWidget {
  final AddressTypeEntity entity;

  const AddressTypeWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final addressTypeProvider = context.watch<AddressTypeProvider>();
    final isSelected = addressTypeProvider.isSelected(entity);

    return GestureDetector(
      onTap: () async {
        addressTypeProvider.onSelect(entity);
        if (entity.id == addressTypeProvider.list.length - 1) {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (bottomSheetContext) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
                ),
                child: AddressTypeBottomSheetWidget(),
              );
            },
          );
        }
      },
      child: Container(
        height: 40.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100.r),
          color: isSelected ? context.colors.primary : Colors.white,
          border: Border.all(
            color: !isSelected ? Color(0xFFC7C7C7) : context.colors.primary,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                entity.id == addressTypeProvider.list.length - 1
                    ? LanguageProvider.translate('address', entity.name)
                    : entity.name,
                style: context.text.bodyMedium!.copyWith(
                  color: isSelected ? Colors.white : Color(0xFFC7C7C7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
