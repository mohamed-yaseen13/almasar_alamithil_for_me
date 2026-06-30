import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentRowWidget extends StatelessWidget {
  final Map<String, dynamic> entity;

  const PaymentRowWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(entity['text'], style: entity['style']),
          Text(entity['value'], style: entity['style']),
        ],
      ),
    );
  }
}
