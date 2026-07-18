import 'package:almasar_alamithil/features/auth/domain/entities/user_entity.dart';
import 'package:almasar_alamithil/features/auth/domain/repositories/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class AuthUseCases {
  AuthRepo authRepo;

  AuthUseCases(this.authRepo);

  Future<Either<DioException, dynamic>> sendOtpCode(
    Map<String, dynamic> data,
  ) async {
    return authRepo.sendOtpCode(data);
  }

  Future<Either<DioException, UserEntity>> checkCode(
    Map<String, dynamic> data,
  ) async {
    return authRepo.checkCode(data);
  }

  Future<Either<DioException, UserEntity>> updateProfile(
    Map<String, dynamic> data,
  ) async {
    return authRepo.updateProfile(data);
  }

  Future<Either<DioException, UserEntity>> getProfile() async {
    return authRepo.getProfile();
  }

  Future<Either<DioException, String>> refreshToken(
    Map<String, dynamic> data,
  ) async {
    return authRepo.refreshToekn(data);
  }

  Future<Either<DioException, String>> logout(Map<String, dynamic> data) async {
    return authRepo.logout(data);
  }

  Future<Either<DioException, String>> deleteAccount() async {
    return authRepo.deleteAccount();
  }
}
