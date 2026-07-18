import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/settings_entity.dart';
import '../repositories/settings_repo.dart';

class SettingsUseCases {
  SettingsRepo repo;

  SettingsUseCases(this.repo);

  Future<Either<DioException, SettingsEntity>> getSettings() async {
    return repo.getSettings();
  }
}
