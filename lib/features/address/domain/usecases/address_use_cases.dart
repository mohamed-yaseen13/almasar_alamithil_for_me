import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/address_entity.dart';
import '../repositories/address_repo.dart';

class AddressUseCases {
  AddressRepo repo;

  AddressUseCases(this.repo);

  Future<Either<DioException, List<AddressEntity>>> getAddresses() async {
    return repo.getAddresses();
  }

  Future<Either<DioException, AddressEntity>> createAddress(
    Map<String, dynamic> data,
  ) async {
    return repo.createAddress(data);
  }

  Future<Either<DioException, AddressEntity>> editAddress(
    Map<String, dynamic> data,
  ) async {
    return repo.editAddress(data);
  }

  Future<Either<DioException, bool>> deleteAddress(
    Map<String, dynamic> data,
  ) async {
    return repo.deleteAddress(data);
  }
}
