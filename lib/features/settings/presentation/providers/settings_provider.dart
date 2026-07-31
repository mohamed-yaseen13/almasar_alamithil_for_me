import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/guest_dialog.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/logout/logout_bottom_sheet.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/faq_categories_provider.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/profile_setting_entity.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:almasar_alamithil/features/settings/domain/usecases/settings_use_cases.dart';
import 'package:almasar_alamithil/features/settings/presentation/pages/webview_page.dart';
import 'package:almasar_alamithil/features/tickets/presentation/provider/tickets_provider.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/app_review.dart';
import '../../../driver/presentation/providers/profile/driver_profile_operations.dart';
import '../../domain/entities/social_entity.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsEntity? data;

  Map<String, dynamic>? inputs;

  bool isError = false;

  final SettingsUseCases useCase;
  SettingsProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getSettings();
    result.fold(
      (l) {
        isError = true;
        showToast(l.message!);
      },
      (r) {
        data = r;
        notifyListeners();
      },
    );
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  List<ProfileSettingEntity> get profileSettings {
    final context = Constants.globalContext();
    final loginProvider = context.read<LoginProvider>();
    return [
      if (LoginProvider.isUserType)...[
        ProfileSettingEntity(
          icon: AppImages.profileIcon,
          name: 'profile',
          onTap: () {
            checkGuest(() {
              context.read<ProfileProvider>().goTo(text: 'profile');
            });
          },
        ),
        if (data?.showBranches ?? false)

          ProfileSettingEntity(
            icon: AppImages.branchesIcon,
            name: 'branches',
            onTap: () {
              context.read<BranchProvider>().goToPage();
            },
          ),

        ProfileSettingEntity(
          icon: AppImages.walletSettingsIcon,
          name: 'wallet',
          onTap: () {
            checkGuest(() {
              context.read<WalletProvider>().goToPage({'page': 1});
            });
          },
        ),
      ],

      ProfileSettingEntity(
        icon: AppImages.languageIcon,
        name: 'language',
        onTap: () {
          context.read<LanguageProvider>().goTo();
        },
      ),
      if(AppReviewService.instance.isAvailable)ProfileSettingEntity(
        icon: AppImages.rateUs,
        name: 'rate_us',
        onTap: () {
          AppReviewService.instance.requestReview();
          // AppReviewService.instance.openStore();
        },
      ),
      // if(LoginProvider.isUserType)...[
      //   ProfileSettingEntity(
      //     icon: AppImages.addressIcon,
      //     name: 'address',
      //     onTap: () {
      //       checkGuest(() {
      //         context.read<AddressProvider>().goToPage();
      //       });
      //     },
      //   ),
      //   ProfileSettingEntity(
      //     icon: AppImages.supportIcon,
      //     name: 'support',
      //     onTap: () {
      //       checkGuest(() {
      //         context.read<TicketsProvider>().goToTicketsPage();
      //       });
      //     },
      //   ),
      // ],

      ProfileSettingEntity(
        icon: AppImages.ccImage,
        name: 'cc',
        onTap: () {

        },
        haveArrow: false,
        tail: 'cc_number',
      ),
      ProfileSettingEntity(
        icon: AppImages.vatImage,
        name: 'vat',
        onTap: () {

        },
        haveArrow: false,
        tail: 'vat_number',
      ),

      ProfileSettingEntity(
        icon: AppImages.privacyIcon,
        name: 'privacy',
        onTap: () {
          navP(WebViewPage(title: 'privacy', link: data!.privacyLink!));
        },
      ),
      ProfileSettingEntity(
        icon: AppImages.usIcon,
        name: 'us',
        onTap: () {
          navP(WebViewPage(title: 'us', link: data!.aboutLink!));
        },
      ),
      ProfileSettingEntity(
        icon: AppImages.privacyIcon,
        name: 'terms',
        onTap: () {
          navP(WebViewPage(title: 'terms', link: data!.termsLink!));
        },
      ),
      ProfileSettingEntity(
        icon: AppImages.questionsIcon,
        name: 'questions',
        onTap: () {
          context.read<FaqCategoriesProvider>().goToPage();
        },
      ),
      ProfileSettingEntity(
        icon: AppImages.logoutIcon,
        name: !ProfileProvider.isLogin ? 'login' : 'logout',
        onTap: () async {
          if (!ProfileProvider.isLogin) {
            loginProvider.goTo();
            return;
          }
          await bottomSheetDialog(
            LogoutBottomSheet(
              title: LanguageProvider.translate('auth', 'logout'),
              description: LanguageProvider.translate('auth', 'logout2'),
              image: AppImages.logo,
              confirmText: 'logout',
              cancelText: 'cancel',
              confirm: () {
                navPop();
                if(LoginProvider.isUserType){
                  context.read<ProfileProvider>().logout();
                }else{
                  context.read<DriverProfileProvider>().logout();
                }
              },
            ),
          );
        },
      ),
      if (ProfileProvider.isLogin&&LoginProvider.isUserType)
        ProfileSettingEntity(
          icon: AppImages.deleteAccountIcon,
          name: 'delete_account',
          onTap: () async {
            await bottomSheetDialog(
              LogoutBottomSheet(
                title: LanguageProvider.translate(
                  'auth',
                  'delete_account_title',
                ),
                description: LanguageProvider.translate(
                  'auth',
                  'delete_account',
                ),
                image: AppImages.logo,
                confirmText: 'delete_account',
                cancelText: 'cancel',
                confirm: () {
                  navPop();
                  context.read<ProfileProvider>().deleteAccount();
                },
              ),
            );
            // context.read<ProfileProvider>().confirmDeleteAccount();
          },
        ),
    ];
  }

  List<SocialEntity> get socialList {

    return [
      if (data?.facebook!=null)
        SocialEntity(icon: AppImages.facebook, url: data!.facebook!),

      if (data?.instagram != null)
        SocialEntity(icon: AppImages.instagram, url: data!.instagram!),

      if (data?.x != null)
        SocialEntity(icon: AppImages.x, url: data!.x!),

      if (data?.youtube != null)
        SocialEntity(icon: AppImages.youtube, url: data!.youtube!),

      if (data?.tiktok != null)
        SocialEntity(icon: AppImages.tiktok, url: data!.tiktok!),

      if (data?.snapchat != null)
        SocialEntity(icon: AppImages.snapchat, url: data!.snapchat!),

      if (data?.linkedin != null)
        SocialEntity(icon: AppImages.linkedin, url: data!.linkedin!),
    ];
  }

}
