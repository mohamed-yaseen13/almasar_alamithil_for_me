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
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(orderCategoriesList.length, (index) {
              return Padding(
                padding: EdgeInsetsDirectional.only(
                  end: index != orderCategoriesList.length - 1 ? 12.w : 0,
                ),
                child: GestureDetector(
                  onTap: () async {
                    if (index == 2) {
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
        ),
      ],
    );
  }
}
