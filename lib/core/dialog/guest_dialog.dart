import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../features/auth/presentation/providers/login/login_provider.dart';
import '../../features/auth/presentation/providers/profile/profile_provider.dart';
import '../../features/language/presentation/provider/language_provider.dart';
import '../Theme/app_theme.dart';
import '../constants/app_images.dart';
import '../constants/constants.dart';
import '../helper_function/navigation.dart';
import '../widgets/button_widget.dart';
import 'bottom_sheet_dialog.dart';

class GuestDialog extends StatelessWidget {
  const GuestDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: Column(
        spacing: 12.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            AppImages.logoutImage,
            width: 79.w,
            height: 87.h,
            fit: BoxFit.cover,
          ),
          Text(
            LanguageProvider.translate('warning', 'must_login'),
            style: context.text.titleMedium!.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            LanguageProvider.translate('warning', 'must_login_first'),
            style: context.text.bodyMedium,
          ),
          TextButton(
            onPressed: () {
              navPop();
            },
            child: Text(
              LanguageProvider.translate('buttons', 'cancel'),
              style: context.text.titleMedium!.copyWith(
                fontSize: 16.sp,
                color: context.colors.primary,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            child: ButtonWidget(
              onTap: () {
                navPop();
                Constants.globalContext().read<LoginProvider>().goTo();
              },
              text: 'login',
              textStyle: context.text.headlineLarge!.copyWith(
                fontSize: 16.sp,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void checkGuest(Function onTap) async {
  if (ProfileProvider.isLogin) {
    onTap();
  } else {
    await bottomSheetDialog(GuestDialog());
  }
}
