import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MapCenterPin extends StatelessWidget {
  const MapCenterPin({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.only(bottom: 36.h),
        child: Icon(
          Icons.location_on,
          size: 44.sp,
          color: context.colors.primary,
        ),
      ),
    );
  }
}
