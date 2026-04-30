import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String id;
  final String nickname;
  final String avatarUrl;
  final int rating;
  final int wins;
  final int losses;

  const UserModel({
    required this.id,
    required this.nickname,
    required this.avatarUrl,
    this.rating = 1000,
    this.wins = 0,
    this.losses = 0,
  });

  int get totalGames => wins + losses;
  double get winRate => totalGames == 0 ? 0 : (wins / totalGames) * 100;

  String get rank {
    if (rating < 1000) return 'Новичок';
    if (rating < 1500) return 'Знаток';
    if (rating < 2000) return 'Эксперт';
    if (rating < 2500) return 'Мастер';
    return 'Легенда';
  }

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      nickname: map['nickname'] ?? 'Игрок',
      avatarUrl: map['avatarUrl'] ?? '',
      rating: map['rating'] ?? 1000,
      wins: map['wins'] ?? 0,
      losses: map['losses'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'nickname': nickname,
    'avatarUrl': avatarUrl,
    'rating': rating,
    'wins': wins,
    'losses': losses,
  };

  @override
  List<Object?> get props => [id, nickname, rating, wins, losses];
}
