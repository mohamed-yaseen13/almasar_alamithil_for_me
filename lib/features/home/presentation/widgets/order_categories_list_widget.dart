import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/see_all_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/order_category_widget.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_filter_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/widgets/station_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderCategoryEntity {
  String icon;
  String name;

  OrderCategoryEntity({required this.icon, required this.name});
}

class OrderCategoriesListWidget extends StatelessWidget {
  const OrderCategoriesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<OrderCategoryEntity> list = [
      OrderCategoryEntity(icon: AppImages.dayIcon, name: 'day'),
      OrderCategoryEntity(icon: AppImages.monthIcon, name: 'month'),
      OrderCategoryEntity(icon: AppImages.airportIcon, name: 'airport'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SeeAllWidget(text: 'categories', seeAll: false),
        SizedBox(height: 12.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(list.length, (index) {
              return Padding(
                padding: EdgeInsetsDirectional.only(
                  end: index != list.length - 1 ? 12.w : 0,
                ),
                child: GestureDetector(
                  onTap: () async {
                    context.read<StationProvider>().isAirport = false;
                    context.read<StationFilterProvider>().selectedEntity =
                        context.read<StationFilterProvider>().filters[0];
                    if (index == 2) {
                      context.read<StationProvider>().isAirport = true;
                      context.read<StationFilterProvider>().selectedEntity =
                          context.read<StationFilterProvider>().filters[1];
                    }
                    await showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (bottomSheetContext) {
                        return StationBottomSheetWidget();
                      },
                    );
                  },
                  child: OrderCategoryWidget(entity: list[index]),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
