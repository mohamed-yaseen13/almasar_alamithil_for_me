import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CarImagesWidget extends StatelessWidget {
  final CarEntity car;

  const CarImagesWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final carDetailsProvider = context.read<CarDetailsProvider>();

    return SizedBox(
      height: 236.h,
      width: double.infinity,
      child: PageView.builder(
        controller: carDetailsProvider.pageController,
        itemCount: car.images.length,
        onPageChanged: carDetailsProvider.onPageChanged,
        itemBuilder: (context, index) {
          return CachedNetworkImage(
            imageUrl: car.images[index].image,
            width: double.infinity,
            height: 236.h,
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}
