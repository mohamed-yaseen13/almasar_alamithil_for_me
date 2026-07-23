import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/login/login_form_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/login/login_welcome_widget.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_operations.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/Theme/app_theme.dart';
import '../../../language/presentation/provider/language_provider.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loginProvider = context.watch<LoginProvider>();
    final driverProvider = context.watch<DriverProfileProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            LanguageProvider.translate('auth', 'hi'),
            style: context.text.headlineLarge!.copyWith(fontSize: 20.sp),
          ),
          // actions: [
          //   InkWell(
          //     onTap: () => loginProvider.changeType(),
          //     child: Text(
          //       LanguageProvider.translate(
          //         'auth',
          //         loginProvider.isUser ? 'login_as_driver' : "login_as_user",
          //       ),
          //       style: context.text.bodyMedium!.copyWith(
          //         color: context.colors.primary,
          //       ),
          //     ),
          //   ),
          // ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 14.h),
              LoginWelcomeWidget(),
              LoginFormWidget(),
            ],
          ),
        ),
        bottomNavigationBar: CustomBottomNavBarWidget(
          child: ButtonWidget(
            onTap: () {
              loginProvider.isUser
                  ? loginProvider.submit()
                  : driverProvider.submit();
            },
            text: 'login',
            width: 278.w,
          ),
        ),
      ),
    );
  }
}
