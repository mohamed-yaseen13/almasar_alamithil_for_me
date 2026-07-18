import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../models/operation_model.dart';

class WalletDataSource {
  Future<Either<DioException, List<OperationModel>>> getWalletOperations(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.get(
      'get_wallet_operations',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      List<OperationModel> list = [];
      for (var i in r.data['data']) {
        list.add(OperationModel.fromJson(i));
      }
      return Right(list);
    });
  }
}
