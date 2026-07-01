import 'package:almasar_alamithil/features/wallet/domain/entities/wallet_entity.dart';
import 'package:almasar_alamithil/features/wallet/presentation/widgets/transaction_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionsListWidget extends StatelessWidget {
  final WalletEntity wallet;

  const TransactionsListWidget({super.key, required this.wallet});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(wallet.transactions.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: TransactionWidget(transaction: wallet.transactions[index]),
        );
      }),
    );
  }
}
