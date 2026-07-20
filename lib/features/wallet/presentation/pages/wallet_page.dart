import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/wallet/presentation/widgets/transactions_list_widget.dart';
import 'package:almasar_alamithil/features/wallet/presentation/widgets/wallet_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String balance = context
        .watch<ProfileProvider>()
        .userEntity!
        .wallet
        .toStringAsFixed(2);

    return Scaffold(
      appBar: AppBarWidget(title: 'wallet'),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 18.w,
        ).add(EdgeInsets.only(top: 24.h)),
        child: Column(
          spacing: 24.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WalletCardWidget(balance: balance),
            Expanded(child: TransactionsListWidget()),
          ],
        ),
      ),
    );
  }
}
