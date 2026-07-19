class SuggestionModel {
  final String id;
  final String type; // clarity, safety, conciseness
  final String text;
  final String improvement;
  final String targetField;
  final int? targetIndex;

  SuggestionModel({
    required this.id,
    required this.type,
    required this.text,
    required this.improvement,
    required this.targetField,
    this.targetIndex,
  });

  factory SuggestionModel.fromJson(Map<String, dynamic> json) {
    return SuggestionModel(
      id: json['id'] ?? '',
      type: json['type'] ?? 'clarity',
      text: json['text'] ?? '',
      improvement: json['improvement'] ?? '',
      targetField: json['targetField'] ?? '',
      targetIndex: json['targetIndex'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'text': text,
      'improvement': improvement,
      'targetField': targetField,
      'targetIndex': targetIndex,
    };
  }
}
