import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavoriteIconWidget extends StatelessWidget {
  final bool isFavorited;

  const FavoriteIconWidget({super.key, required this.isFavorited});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 4.h,
      right: 4.w,
      child: Container(
        width: 21.w,
        height: 21.h,
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(40),
          shape: BoxShape.circle,
        ),
        child: Icon(
          isFavorited ? Icons.favorite : Icons.favorite_border,
          color: isFavorited ? Colors.red : Colors.white,
          size: 12.sp,
        ),
      ),
    );
  }
}
