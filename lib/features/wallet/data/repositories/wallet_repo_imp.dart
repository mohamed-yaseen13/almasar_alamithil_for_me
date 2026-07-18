import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/wallet_repo.dart';
import '../datasource/wallet_data_source.dart';
import '../models/operation_model.dart';

class WalletRepoImp implements WalletRepo {
  final WalletDataSource dataSource;

  WalletRepoImp(this.dataSource);

  @override
  Future<Either<DioException, List<OperationModel>>> getWalletOperations(
    Map<String, dynamic> data,
  ) async {
    return dataSource.getWalletOperations(data);
  }
}
