import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/logout/logout_bottom_sheet.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/faq_categories_provider.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/setting_entity.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsProvider extends ChangeNotifier {
  List<SettingEntity> settings = [
    SettingEntity(
      icon: AppImages.profileIcon,
      name: 'profile',
      onTap: () {
        Constants.globalContext().read<ProfileProvider>().goTo(text: 'profile');
      },
    ),
    SettingEntity(
      icon: AppImages.branchesIcon,
      name: 'branches',
      onTap: () {
        Constants.globalContext().read<BranchProvider>().goToPage();
      },
    ),
    SettingEntity(
      icon: AppImages.walletSettingsIcon,
      name: 'wallet',
      onTap: () {
        Constants.globalContext().read<WalletProvider>().goTo();
      },
    ),
    SettingEntity(
      icon: AppImages.addressIcon,
      name: 'address',
      onTap: () {
        Constants.globalContext().read<AddressProvider>().goToPage();
      },
    ),
    SettingEntity(icon: AppImages.privacyIcon, name: 'privacy', onTap: () {}),
    SettingEntity(icon: AppImages.usIcon, name: 'us', onTap: () {}),
    SettingEntity(
      icon: AppImages.questionsIcon,
      name: 'questions',
      onTap: () {
        Constants.globalContext().read<FaqCategoriesProvider>().goToPage();
      },
    ),
    SettingEntity(
      icon: AppImages.logoutIcon,
      name: 'logout',
      onTap: () async {
        if (!ProfileProvider.isLogin) {
          return;
        }
        await bottomSheetDialog(LogoutBottomSheet());
      },
    ),
  ];
}
