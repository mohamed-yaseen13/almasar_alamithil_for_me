import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';

class WalletEntity {
  double balance;
  List<Transaction> transactions;

  WalletEntity({required this.balance, required this.transactions});
}

class Transaction {
  String icon;
  String name;
  String date;
  String price;
  bool isAdding;

  Transaction({
    required this.icon,
    required this.name,
    required this.date,
    required this.price,
    required this.isAdding,
  });

  String get currencyString {
    return LanguageProvider.translate('car', 'currency');
  }

  String getString(String value) {
    return "$value $currencyString";
  }
}
