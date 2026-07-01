import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/addresses_list_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/delivery_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_filter_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/widgets/station_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderDeliveryWidget extends StatelessWidget {
  final DeliveryEntity entity;

  const OrderDeliveryWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final deliveryProvider = context.read<DeliveryProvider>();
    final isSelected = deliveryProvider.isSelected(entity);

    return GestureDetector(
      onTap: () async {
        deliveryProvider.onSelect(entity);
        if (entity.id == 0) {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (bottomSheetContext) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
                ),
                child: AddressesListWidget(),
              );
            },
          );
        } else {
          context.read<StationFilterProvider>().selectedEntity = context
              .read<StationFilterProvider>()
              .filters[0];
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (bottomSheetContext) {
              return StationBottomSheetWidget();
            },
          );
        }
      },
      child: Container(
        width: 150.w,
        height: 84.h,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFFF0F4FF) : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? context.colors.primary : Color(0xFFEDEDF3),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgWidget(
              svg: entity.icon,
              color: isSelected ? context.colors.primary : Color(0xFF444650),
            ),
            SizedBox(height: 8.h),
            Text(
              LanguageProvider.translate('car', entity.name),
              style: context.text.titleMedium!.copyWith(
                fontSize: 14.sp,
                color: isSelected ? context.colors.primary : Color(0xFF444650),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
