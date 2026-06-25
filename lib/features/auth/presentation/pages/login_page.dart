import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/login/login_form_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/login/login_welcome_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loginProvider = context.watch<LoginProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 64.h),
              LoginWelcomeWidget(),
              LoginFormWidget(),
            ],
          ),
        ),
        bottomNavigationBar: CustomBottomNavBarWidget(
          child: ButtonWidget(
            onTap: () {
              loginProvider.submit();
            },
            text: 'login',
            borderRadius: 16.r,
            width: 278.w,
          ),
        ),
      ),
    );
  }
}
