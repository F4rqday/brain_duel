import 'package:equatable/equatable.dart';

enum GameStatus { waiting, playing, finished }

class PlayerData extends Equatable {
  final String userId;
  final String nickname;
  final String avatarUrl;
  final int score;
  final List<int?> answers;

  const PlayerData({
    required this.userId,
    required this.nickname,
    required this.avatarUrl,
    this.score = 0,
    this.answers = const [],
  });

  factory PlayerData.fromMap(Map<String, dynamic> map) => PlayerData(
    userId: map['userId'] ?? '',
    nickname: map['nickname'] ?? '',
    avatarUrl: map['avatarUrl'] ?? '',
    score: map['score'] ?? 0,
    answers: List<int?>.from(map['answers'] ?? []),
  );

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'nickname': nickname,
    'avatarUrl': avatarUrl,
    'score': score,
    'answers': answers,
  };

  @override
  List<Object?> get props => [userId, score, answers];
}

class GameModel extends Equatable {
  final String id;
  final GameStatus status;
  final PlayerData player1;
  final PlayerData player2;
  final int currentQuestion;
  final String category;
  final List<String> questionIds;

  const GameModel({
    required this.id,
    required this.status,
    required this.player1,
    required this.player2,
    this.currentQuestion = 0,
    required this.category,
    this.questionIds = const [],
  });

  factory GameModel.fromMap(Map<String, dynamic> map, String id) => GameModel(
    id: id,
    status: GameStatus.values.firstWhere(
      (e) => e.name == map['status'],
      orElse: () => GameStatus.waiting,
    ),
    player1: PlayerData.fromMap(
      Map<String, dynamic>.from(map['player1'] ?? {}),
    ),
    player2: PlayerData.fromMap(
      Map<String, dynamic>.from(map['player2'] ?? {}),
    ),
    currentQuestion: map['currentQuestion'] ?? 0,
    category: map['category'] ?? '',
    questionIds: List<String>.from(map['questionIds'] ?? []),
  );

  @override
  List<Object?> get props => [id, status, currentQuestion];
}
