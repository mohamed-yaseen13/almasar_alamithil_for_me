import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/contact.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class WhatsappWidget extends StatelessWidget {
  const WhatsappWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SettingsEntity settingsEntity = context.read<SettingsProvider>().data!;
    String? whats = settingsEntity.whatsapp;
    if (whats == null) {
      return SizedBox.shrink();
    }
    return InkWell(
      onTap: () {
        ContactHelper.openWhatsApp(whats, '');
      },
      child: Container(
        decoration: BoxDecoration(
          // borderRadius: BorderRadiusDirectional.only(
          //   topEnd: Radius.circular(14.r),
          //   bottomStart: Radius.circular(14.r),
          // ),
          shape: BoxShape.circle,
          color: Color(0xff60D76A),
          // boxShadow: [
          //   BoxShadow(
          //     offset: Offset(0, 0.68.h),
          //     blurRadius: 2.04.r,
          //     color: Color(0xFF000000).withAlpha(51),
          //   ),
          // ],
        ),
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        // child: Row(
        //   spacing: 8.w,
        //   mainAxisSize: MainAxisSize.min,
        //   children: [
        //     SvgWidget(svg: AppImages.whatsppIcon, width: 20.w),
        //     Text(
        //       LanguageProvider.translate('nav_bar', 'whats'),
        //       style: context.text.headlineLarge!.copyWith(
        //         fontSize: 7.sp,
        //         color: Color(0xFF60D76A),
        //       ),
        //     ),
        //   ],
        // ),
        child: SvgWidget(svg: AppImages.whatsppIcon, width: 30.w),
      ),
    );
  }
}
