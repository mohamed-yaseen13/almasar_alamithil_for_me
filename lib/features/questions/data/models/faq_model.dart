import '../../domain/entities/faq_entity.dart';

class FaqModel extends FaqEntity {
  FaqModel({
    required super.id,
    required super.faqCategoryId,
    required super.image,
    required super.question,
    required super.answer,
  });

  factory FaqModel.fromJson(Map json) {
    return FaqModel(
      id: json['id'],
      faqCategoryId: json['faq_category_id'],
      image: json['image'],
      question: json['question'],
      answer: json['answer'],
    );
  }
}
