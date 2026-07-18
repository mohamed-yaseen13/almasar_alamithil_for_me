import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/operation_entity.dart';

abstract class WalletRepo {
  Future<Either<DioException, List<OperationEntity>>> getWalletOperations(
    Map<String, dynamic> data,
  );
}
