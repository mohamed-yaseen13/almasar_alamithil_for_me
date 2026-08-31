import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_images.dart';
import '../../../../../core/helper_function/location.dart';
import '../../../../../core/widgets/svg_widget.dart';
import '../../../../../core/widgets/text_field_widget.dart';
import '../../../../language/presentation/provider/language_provider.dart';
import '../../providers/car_details_provider.dart';
import '../../providers/car_map_provider.dart';

class MapWidget extends StatelessWidget {
  const MapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final carDetails = context.watch<CarDetailsProvider>();
    return Column(
      children: [
        SizedBox(height: 15.h),
        Row(
          children: [
            SvgWidget(svg: AppImages.locationIcon),
            SizedBox(width: 10.w,),
            Text(LanguageProvider.translate('global', 'delivery_location')),
          ],
        ),
        SizedBox(height: 15.h),
        SizedBox(
          child: TextFieldWidget(controller: carDetails.productionText,
            onChange: carDetails.onTextChanged,
            color: Colors.white,
            height: 45.h,
            borderColor: Colors.grey.shade500,hintText: LanguageProvider.translate('app_bar','search'),),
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
                  onMapCreated: carDetails.createController,
                  onCameraMove: carDetails.setCameraPosition,
                  onCameraIdle: carDetails.cameraIdl,
                  myLocationButtonEnabled: false,
                  gestureRecognizers: {
                    Factory<OneSequenceGestureRecognizer>(
                          () => EagerGestureRecognizer(),
                    ),
                  },
                ),
                Center(
                  child: Icon(Icons.location_pin,color: Colors.red,size: 30,),
                ),
                PositionedDirectional(
                  end: 16.w,
                  bottom: 16.h,
                  child: Material(
                    color: Colors.white,
                    elevation: 4,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () async {
                        final currentLocation = await determinePosition();
                        carDetails.latLng = currentLocation;
                        await carDetails.controller?.animateCamera(
                          CameraUpdate.newLatLngZoom(currentLocation, 14),
                        );
                        carDetails.rebuild();
                      },
                      child: Padding(
                        padding: EdgeInsets.all(10.w),
                        child: Icon(
                          Icons.my_location,
                          color: Theme.of(context).primaryColor,
                          size: 22.sp,
                        ),
                      ),
                    ),
                  ),
                ),
                if(carDetails.predictions.isNotEmpty)SizedBox(height: 1.h,),
                if(carDetails.predictions.isNotEmpty)Center(
                  child: Container(
                    height: .30.sh,
                    width: .80.sw,
                    margin: EdgeInsets.symmetric(vertical: 10.h),
                    color: Colors.white,
                    child: ListView.separated(
                      itemCount: carDetails.predictions.length,
                      itemBuilder: (ctx,i){
                        return Padding(
                          padding: EdgeInsets.all(5.w),
                          child: InkWell(
                            onTap: (){
                              carDetails.displayPrediction(carDetails.predictions[i], );
                            },
                            child: Row(
                              children: [
                                Icon(Icons.location_pin,size: 20,),
                                SizedBox(width: 10.w,),
                                Expanded(
                                  child: Text(carDetails.predictions[i].description??"",style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 10.sp,
                                  ),),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return Divider();
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
