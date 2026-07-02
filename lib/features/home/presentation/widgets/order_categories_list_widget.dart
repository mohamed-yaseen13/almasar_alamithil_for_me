import 'package:almasar_alamithil/core/widgets/see_all_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_operations.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/order_category_widget.dart';
import 'package:almasar_alamithil/features/order/domain/entities/home_page/order_category_entity.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_operations.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/widgets/station_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderCategoriesListWidget extends StatelessWidget {
  const OrderCategoriesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SeeAllWidget(text: 'categories', seeAll: false),
        SizedBox(height: 12.h),
        Row(
          spacing: 12.w,
          children: List.generate(orderCategoriesList.length, (index) {
            return Expanded(
              child: GestureDetector(
                onTap: () async {
                  if (orderCategoriesList[index].name == 'airport') {
                    context.read<StationProvider>().selectAirPort();
                    await showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (bottomSheetContext) {
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: MediaQuery.of(
                              bottomSheetContext,
                            ).viewInsets.bottom,
                          ),
                          child: StationBottomSheetWidget(),
                        );
                      },
                    );
                  } else {
                    context.read<CarProvider>().goToSearchPage();
                  }
                },
                child: OrderCategoryWidget(
                  entity: orderCategoriesList[index],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
