import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/dialog_maps.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/branch/domain/entities/branch_entity.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/cars_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BranchButtonsRowWidget extends StatelessWidget {
  final BranchEntity entity;

  const BranchButtonsRowWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: ButtonWidget(
            onTap: () {
              openDialogMapsSheet(entity.lat, entity.lng);
            },
            text: 'get_directions',
            boxFit: BoxFit.scaleDown,
            color: Colors.white,
            borderRadius: 20.r,
            borderColor: context.colors.primary,
            textStyle: context.text.headlineLarge!.copyWith(
              fontSize: Constants.isTablet?12.sp: 14.sp,
              color: context.colors.primary,
            ),
          ),
        ),
        SizedBox(width: 10.w,),
        Expanded(
          child: Material(
            elevation: 5,
            shadowColor: context.colors.primary,
            borderRadius: BorderRadius.circular(20.r),
            child: ButtonWidget(
              onTap: () {
                context.read<BranchSelectorProvider>().onSelect(entity);
                if (context.read<CarDetailsProvider>().amIInCarPage == false) {
                  context.read<CarsProvider>().goToPage({'type': 'day'});
                } else {
                  navPop();
                }
              },
              text: 'select_branch',


              borderRadius: 20.r,
              textStyle: context.text.headlineLarge!.copyWith(
                fontSize: 14.sp,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
