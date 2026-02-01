class Questionnaire {
  final List<Section> sections;

  Questionnaire({required this.sections});

  factory Questionnaire.fromJson(Map<String, dynamic> json) {
    return Questionnaire(
      sections: (json['sections'] as List)
          .map((i) => Section.fromJson(i))
          .toList(),
    );
  }
}

class Section {
  final String id;
  final String title;
  final List<Question> questions;

  Section({required this.id, required this.title, required this.questions});

  factory Section.fromJson(Map<String, dynamic> json) {
    return Section(
      id: json['id'],
      title: json['title'],
      questions: (json['questions'] as List)
          .map((i) => Question.fromJson(i))
          .toList(),
    );
  }
}

class Question {
  final String id;
  final String text;
  final String type;
  final List<String>? options;

  Question({
    required this.id,
    required this.text,
    required this.type,
    this.options,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      text: json['text'],
      type: json['type'],
      options: json['options'] != null
          ? List<String>.from(json['options'])
          : null,
    );
  }
}
