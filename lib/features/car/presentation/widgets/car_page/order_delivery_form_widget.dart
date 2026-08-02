import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/core/widgets/validation_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/order_delivery_list_widget.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class OrderDeliveryFormWidget extends StatelessWidget {
  const OrderDeliveryFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final addressSelectorProvider = context.watch<AddressSelectorProvider>();
    final branchSelectorProvider = context.watch<BranchSelectorProvider>();
    final carDetails = context.watch<CarDetailsProvider>();
    final settings = context.watch<SettingsProvider>().data!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('car', 'receipt_method'),
          style: context.text.titleMedium,
        ),
        SizedBox(height: 12.h),
        carDetails.isStation
            ? Text(
                LanguageProvider.translate(
                  'home',
                  (carDetails.inputs!['station'] as StationEntity).name,
                ),
                style: context.text.titleMedium,
              )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OrderDeliveryListWidget(),
                  if(branchSelectorProvider.selectedEntity==null&&!carDetails.isStation&&settings.activeCreateMap)...[
                    SizedBox(height: 15.h),
                    Row(
                      children: [
                        SvgWidget(svg: AppImages.locationIcon),
                        SizedBox(width: 10.w,),
                        Text(LanguageProvider.translate('global', 'delivery_location')),
                      ],
                    ),
                    SizedBox(height: 15.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 1.sw,
                        height: .30.sh,
                        child: Stack(
                          children: [
                            GoogleMap(
                              initialCameraPosition: CameraPosition(
                                target: carDetails.latLng!,
                                zoom: 14,
                              ),
                              onCameraMove: carDetails.setCameraPosition,
                              onCameraIdle: carDetails.cameraIdl,
                              gestureRecognizers: {
                                Factory<OneSequenceGestureRecognizer>(
                                      () => EagerGestureRecognizer(),
                                ),
                              },
                            ),
                            Center(
                              child: Icon(Icons.location_pin,color: Colors.red,size: 30,),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  // SizedBox(height: 8.h),
                  // ValidationWidget(
                  //   conditions: [
                  //     {
                  //       "value":
                  //           addressSelectorProvider.selectedEntity == null &&
                  //           branchSelectorProvider.selectedEntity == null,
                  //       "text": "delivery_method_required",
                  //     },
                  //   ],
                  // ),
                ],
              ),
      ],
    );
  }
}
