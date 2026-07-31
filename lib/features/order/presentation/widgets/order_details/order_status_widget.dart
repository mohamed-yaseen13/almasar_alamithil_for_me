import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/step_entity.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../core/helper_function/convert.dart';
import '../../../../request_permission/tracking/map_track_provider.dart';

class OrderStatusWidget extends StatelessWidget {
  final StepEntity step;
  final OrderEntity order;

  const OrderStatusWidget({super.key, required this.step, required this.order});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: 12.w),
      child: Opacity(
        opacity: step.id > order.status.index + 1 ? 0.5 : 1,
        child: SizedBox(
          width: 263.w,
          height: 80.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LanguageProvider.translate('order', step.title),
                    style: context.text.bodyMedium!.copyWith(
                      color: step.id == order.status.index + 1
                          ? context.colors.primary
                          : Color(0xFF1A1C1E),
                    ),
                  ),
                  // if([3,4].contains(step.id)&&(order.status.index+1)==step.id
                  // &&LoginProvider.isUserType&&!(order.userInfoClass?.isUser??true))ButtonWidget(onTap: (){
                  //   Provider.of<MapTrackProvider>(context,listen: false).goToMapTrackPage( lat: convertDataToDouble(order.userInfoClass!.lat!),
                  //       lng: convertDataToDouble(order.userInfoClass!.lng!), name: order.userInfoClass!.name??"",
                  //       locationClass: order.locationClass, id: order.id,
                  //       deliveryId: order.userInfoClass!.id);
                  // }, text: 'track_driver',takeSmallestWidth: true,
                  // height: 0.04.sh,borderRadius: 6,padding: EdgeInsets.symmetric(horizontal: .03.sw),),
                ],
              ),
              SizedBox(height: 4.h),
              Text(
                LanguageProvider.translate('order', step.subtitle),
                style: context.text.bodyMedium!.copyWith(
                  fontSize: 12.sp,
                  color: Color(0xFF444650),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
