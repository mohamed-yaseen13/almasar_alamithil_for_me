import 'package:in_app_review/in_app_review.dart';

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
