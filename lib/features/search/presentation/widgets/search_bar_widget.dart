import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // nav to search screen
      },
      child: Container(
        width: 343.w,
        height: 48.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: Colors.white,
          border: Border.all(color: Color(0xFFAAAAAA)),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Center(
            child: Row(
              children: [
                SvgWidget(svg: AppImages.searchIcon),
                SizedBox(width: 12.w),
                Text(
                  LanguageProvider.translate('home', 'search'),
                  style: context.text.bodyMedium!.copyWith(
                    color: Color(0xFFAAAAAA),
                  ),
                ),
                Spacer(),
                SvgWidget(svg: AppImages.filterIcon),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
