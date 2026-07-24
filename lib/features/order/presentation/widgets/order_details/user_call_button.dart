import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/Theme/app_theme.dart';
import '../../../../../core/helper_function/contact.dart';
import '../../../../language/presentation/provider/language_provider.dart';

class UserCallButton extends StatelessWidget {
  final String phone;

  const UserCallButton({super.key,required this.phone});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        ContactHelper.callPhone(phone, '966');
      },
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        height: 40.h,
        decoration: BoxDecoration(
          color: context.colors.primary,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.phone_in_talk_outlined,
              color: Colors.white,
              size: 18.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              LanguageProvider.translate('buttons', 'call'),
              style: context.text.bodyMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
