import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/logout/logout_bottom_sheet.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/faq_categories_provider.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/profile_setting_entity.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:almasar_alamithil/features/settings/domain/usecases/settings_use_cases.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsProvider extends ChangeNotifier {
  List<ProfileSettingEntity> profileSettings = [
    ProfileSettingEntity(
      icon: AppImages.profileIcon,
      name: 'profile',
      onTap: () {
        Constants.globalContext().read<ProfileProvider>().goTo(text: 'profile');
      },
    ),
    if (Constants.globalContext().read<SettingsProvider>().data!.showBranches)
      ProfileSettingEntity(
        icon: AppImages.branchesIcon,
        name: 'branches',
        onTap: () {
          Constants.globalContext().read<BranchProvider>().goToPage();
        },
      ),
    ProfileSettingEntity(
      icon: AppImages.walletSettingsIcon,
      name: 'wallet',
      onTap: () {
        Constants.globalContext().read<WalletProvider>().goToPage({'page': 1});
      },
    ),
    ProfileSettingEntity(
      icon: AppImages.addressIcon,
      name: 'address',
      onTap: () {
        Constants.globalContext().read<AddressProvider>().goToPage();
      },
    ),
    ProfileSettingEntity(
      icon: AppImages.privacyIcon,
      name: 'privacy',
      onTap: () {
        Constants.globalContext().read<SettingsProvider>().data!.privacyLink;
      },
    ),
    ProfileSettingEntity(
      icon: AppImages.usIcon,
      name: 'us',
      onTap: () {
        Constants.globalContext().read<SettingsProvider>().data!.aboutLink;
      },
    ),
    ProfileSettingEntity(
      icon: AppImages.usIcon,
      name: 'terms',
      onTap: () {
        Constants.globalContext().read<SettingsProvider>().data!.termsLink;
      },
    ),
    ProfileSettingEntity(
      icon: AppImages.questionsIcon,
      name: 'questions',
      onTap: () {
        Constants.globalContext().read<FaqCategoriesProvider>().goToPage();
      },
    ),
    ProfileSettingEntity(
      icon: AppImages.logoutIcon,
      name: 'logout',
      onTap: () async {
        if (!ProfileProvider.isLogin) {
          return;
        }
        await bottomSheetDialog(LogoutBottomSheet());
      },
    ),
    ProfileSettingEntity(
      icon: AppImages.deleteAccountIcon,
      name: 'delete_account',
      onTap: () async {
        if (!ProfileProvider.isLogin) {
          return;
        }
        Constants.globalContext()
            .read<ProfileProvider>()
            .confirmDeleteAccount();
      },
    ),
  ];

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
      },
    );
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }
}
