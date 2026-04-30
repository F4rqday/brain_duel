import 'package:equatable/equatable.dart';

class QuestionModel extends Equatable {
  final String id;
  final String text;
  final List<String> options;
  final int correctIndex;
  final String category;

  const QuestionModel({
    required this.id,
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.category,
  });

  factory QuestionModel.fromMap(Map<String, dynamic> map, String id) {
    return QuestionModel(
      id: id,
      text: map['text'] ?? '',
      options: List<String>.from(map['options'] ?? []),
      correctIndex: map['correctIndex'] ?? 0,
      category: map['category'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
    'text': text,
    'options': options,
    'correctIndex': correctIndex,
    'category': category,
  };

  @override
  List<Object?> get props => [id, text, correctIndex];
}
