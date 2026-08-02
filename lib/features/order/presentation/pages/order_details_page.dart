import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_lotties.dart';
import 'package:almasar_alamithil/core/helper_function/contact.dart';
import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/loading_animation_widget.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_button_operation_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_car_specs_list_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_details_list_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_payment_summary_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_status_list_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../widgets/order_details/order_details_user_card.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    OrderDetailsProvider orderDetailsProvider = context.watch();
    OrderEntity? order = orderDetailsProvider.data;
    return Scaffold(
      appBar: AppBarWidget(title: 'order_details'),
      body: Builder(
        builder: (context) {
          if (order == null) {
            return Center(
              child: LoadingAnimationWidget(gif: AppLottie.loading),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                CachedNetworkImage(
                  imageUrl: order.car.image!.image,
                  width: double.infinity,
                  height: 236.h,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 24.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 24.h,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(order.car.name, style: context.text.headlineLarge)),
                          SizedBox(width: 10.w,),
                          if(order.ino!=null)ButtonWidget(onTap: (){
                            ContactHelper.launchLink('https://almasaralamithil.com/invoice_details/${order.ino}');
                          },
                            text: 'show_invoice',
                            takeSmallestWidth: true,),
                        ],
                      ),
                      OrderCarSpecsListWidget(order: order),
                      OrderDetailsListWidget(order: order),
                      ...[
                        if (order.userInfoClass != null)
                          OrderDetailsUserCard(user: order.userInfoClass!),
                      ],
                      OrderPaymentSummaryWidget(order: order),
                      OrderStatusListWidget(order: order),
                      SizedBox(height: 0),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: order == null
          ? null
          : CustomBottomNavBarWidget(child: orderDetailsProvider.btnWidget),
    );
  }
}
