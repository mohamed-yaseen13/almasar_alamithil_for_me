class QuestionEntity {
  String question;
  String answer;
  bool isExpanded;

  QuestionEntity({
    required this.question,
    required this.answer,
    this.isExpanded = false,
  });
}
