import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_operations.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/home_page/order_category_entity.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_operations.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/widgets/station_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeProvider extends ChangeNotifier {
  void orderCategoriesOnTap(int index) async {
    if (orderCategoriesList[index].name == 'airport') {
      Constants.globalContext().read<StationProvider>().selectAirPort();
      await showModalBottomSheet(
        context: Constants.globalContext(),
        isScrollControlled: true,
        builder: (bottomSheetContext) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
            ),
            child: StationBottomSheetWidget(),
          );
        },
      );
    } else {
      Constants.globalContext().read<CarProvider>().goToSearchPage();
    }
  }
}
