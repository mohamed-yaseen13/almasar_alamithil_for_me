import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:provider/provider.dart';

class AppReviewService {
  AppReviewService._();

  static final instance = AppReviewService._();

  final InAppReview _review = InAppReview.instance;

  late final bool isAvailable;

  Future<void> init() async {
    isAvailable = await _review.isAvailable();
  }

  Future<void> requestReview() async {
    if (!isAvailable) return;
    await _review.requestReview();
  }
}