import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/operation_entity.dart';
import '../repositories/wallet_repo.dart';

class WalletUseCases {
  WalletRepo repo;

  WalletUseCases(this.repo);

  Future<Either<DioException, List<OperationEntity>>> getWalletOperations(
    Map<String, dynamic> data,
  ) async {
    return repo.getWalletOperations(data);
  }
}
