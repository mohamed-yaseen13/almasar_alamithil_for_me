import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentRowWidget extends StatelessWidget {
  final Map<String, dynamic> entity;
  final TextStyle? style;

  const PaymentRowWidget({super.key, required this.entity, this.style});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(entity['text'], style: entity['style']),
          Text(entity['value'], style: style ?? entity['style']),
        ],
      ),
    );
  }
}
