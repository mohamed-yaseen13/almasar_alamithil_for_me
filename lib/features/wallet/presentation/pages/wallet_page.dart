import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:almasar_alamithil/features/wallet/presentation/widgets/transactions_list_widget.dart';
import 'package:almasar_alamithil/features/wallet/presentation/widgets/wallet_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    final walletProvider = context.watch<WalletProvider>();

    return Scaffold(
      appBar: AppBarWidget(title: 'wallet'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              WalletCardWidget(
                balance: walletProvider.wallet.balance.toString(),
              ),
              SizedBox(height: 24.h),
              TransactionsListWidget(wallet: walletProvider.wallet),
            ],
          ),
        ),
      ),
    );
  }
}
