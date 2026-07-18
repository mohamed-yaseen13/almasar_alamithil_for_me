import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/settings_repo.dart';
import '../datasource/settings_data_source.dart';
import '../models/settings_model.dart';

class SettingsRepoImp implements SettingsRepo {
  final SettingsDataSource dataSource;

  SettingsRepoImp(this.dataSource);

  @override
  Future<Either<DioException, SettingsModel>> getSettings() async {
    return dataSource.getSettings();
  }
}
