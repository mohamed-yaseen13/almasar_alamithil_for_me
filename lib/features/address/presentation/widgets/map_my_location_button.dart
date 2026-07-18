import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MapMyLocationButton extends StatelessWidget {
  const MapMyLocationButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: context.theme.cardColor,
      mini: true,
      child: Icon(
        Icons.my_location,
        color: context.colors.primary,
        size: 20.sp,
      ),
    );
  }
}
