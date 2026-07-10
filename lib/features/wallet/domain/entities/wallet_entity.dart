class WalletEntity {
  double balance;
  List<Transaction> transactions;

  WalletEntity({required this.balance, required this.transactions});
}

class Transaction {
  String icon;
  String name;
  String date;
  double price;
  bool isAdding;

  Transaction({
    required this.icon,
    required this.name,
    required this.date,
    required this.price,
    required this.isAdding,
  });
}
