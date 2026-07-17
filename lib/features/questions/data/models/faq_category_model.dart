import '../../domain/entities/faq_category_entity.dart';
import 'faq_model.dart';

class FaqCategoryModel extends FaqCategoryEntity {
  FaqCategoryModel({
    required super.id,
    required super.name,
    required super.faq,
  });

  factory FaqCategoryModel.fromJson(Map json) {
    List<FaqModel> faq = [];

    if (json.containsKey('faq') && json['faq'] != null) {
      for (var i in json['faq']) {
        faq.add(FaqModel.fromJson(i));
      }
    }

    return FaqCategoryModel(id: json['id'], name: json['name'], faq: faq);
  }
}
