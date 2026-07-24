import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/contact.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../../../../core/Theme/app_theme.dart';

import '../../../../language/presentation/provider/language_provider.dart';

class UserMessageButton extends StatelessWidget {
  final String phone;

  const UserMessageButton({super.key,required this.phone});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        ContactHelper.openWhatsApp(phone);
      },
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        height: 40.h,
        decoration: BoxDecoration(
          border: Border.all(color: context.colors.primary),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgWidget(svg: AppImages.whatsppIcon,width: 18.sp,),
            SizedBox(width: 8.w),
            Text(
              LanguageProvider.translate('buttons', 'chatting'),
              style: context.text.bodyMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: context.colors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
