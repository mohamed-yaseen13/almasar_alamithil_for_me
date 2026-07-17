import 'faq_entity.dart';

class FaqCategoryEntity {
  int id;
  String name;
  List<FaqEntity> faq;

  FaqCategoryEntity({required this.id, required this.name, required this.faq});
}
