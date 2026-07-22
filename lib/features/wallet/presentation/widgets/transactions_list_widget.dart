import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:almasar_alamithil/features/wallet/presentation/widgets/transaction_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class TransactionsListWidget extends StatelessWidget {
  const TransactionsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();

    if (provider.data == null) {
      return Center(child: CircularProgressIndicator());
    }

    if (provider.data!.isEmpty) {
      return SizedBox();
    }

    return SingleChildScrollView(
      controller: provider.controller,
      physics: AlwaysScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(provider.data!.length, (index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: TransactionWidget(transaction: provider.data![index]),
          );
        }),
      ),
    );
  }
}
