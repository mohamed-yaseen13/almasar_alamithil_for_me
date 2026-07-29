import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/checkbox_widget.dart';
import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/core/widgets/validation_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../core/helper_function/navigation.dart';
import '../../../../settings/presentation/pages/webview_page.dart';

class LoginFormWidget extends StatelessWidget {
  const LoginFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final loginProvider = context.watch<LoginProvider>();
    final driverProvider = context.watch<DriverProfileProvider>();

    final style = context.text.bodyMedium;

    return Form(
      key: loginProvider.isUser
          ? loginProvider.formKey
          : driverProvider.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTextFieldWidget(
            inputs: loginProvider.isUser
                ? loginProvider.loginInputs
                : driverProvider.driverInputs,
          ),
          if (loginProvider.isUser) ...[
            SizedBox(height: 12.h),
            Row(
              children: [
                CheckBoxWidget(
                  check: loginProvider.isAcceptTerms,
                  onChange: (value) {
                    loginProvider.toggleAcceptTerms();
                  },
                ),
                SizedBox(width: 12.w),
                Text(
                  LanguageProvider.translate('auth', 'accept'),
                  style: style,
                ),
                InkWell(
                  onTap: () {
                    SettingsEntity settings = context
                        .read<SettingsProvider>()
                        .data!;
                    navP(
                      WebViewPage(title: 'terms', link: settings.termsLink!),
                    );
                  },
                  child: Text(
                    LanguageProvider.translate('auth', 'terms'),
                    style: style!.copyWith(color: context.colors.primary),
                  ),
                ),
              ],
            ),
            ValidationWidget(
              conditions: [
                {
                  'value': loginProvider.isAcceptTerms == false,
                  'text': "must_accept_terms",
                },
              ],
            ),
          ],
        ],
      ),
    );
  }
}
