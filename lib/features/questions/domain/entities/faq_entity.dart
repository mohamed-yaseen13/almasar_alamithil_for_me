class FaqEntity {
  int id;
  int faqCategoryId;
  String? image;
  String question;
  String answer;

  FaqEntity({
    required this.id,
    required this.faqCategoryId,
    required this.image,
    required this.question,
    required this.answer,
  });
}
