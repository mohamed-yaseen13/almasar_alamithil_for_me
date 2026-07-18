import 'package:almasar_alamithil/core/helper_function/convert.dart';
import '../../domain/entities/operation_entity.dart';

class OperationModel extends OperationEntity {
  OperationModel({
    required super.id,
    required super.userId,
    required super.amount,
    required super.operation,
    required super.createdAt,
  });

  factory OperationModel.fromJson(Map json) {
    final String createdAt;
    if (json['created_at'] is String) {
      createdAt = convertDateToStringDMMMY(
        convertStringToDateTime(json['created_at'])!,
      );
    } else {
      createdAt = convertDateToStringDMMMY(json['created_at']);
    }
    return OperationModel(
      id: json['id'],
      userId: json['user_id'],
      amount: convertDataToNum(json['amount']),
      operation: json['operation'],
      createdAt: createdAt,
    );
  }
}
