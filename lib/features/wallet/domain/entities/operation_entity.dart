class OperationEntity {
  int id;
  int userId;
  num amount;
  String operation;
  String createdAt;

  OperationEntity({
    required this.id,
    required this.userId,
    required this.amount,
    required this.operation,
    required this.createdAt,
  });
  List<String> ups = ["charge", "refund", "earn"];

  bool get isUp {
    return ups.contains(operation);
  }
}
