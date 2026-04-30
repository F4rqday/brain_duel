import 'package:firebase_database/firebase_database.dart' as rtdb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/game_model.dart';
import '../models/user_model.dart';
import '../../core/constants/app_constants.dart';

class GameRepository {
  final _rtdb = rtdb.FirebaseDatabase.instance;
  final _firestore = FirebaseFirestore.instance;
  final _uuid = const Uuid();

  Future<String> findOrCreateLobby(UserModel user, String category) async {
    final ref = _firestore.collection(AppConstants.lobbiesCollection);

    final snapshot = await ref
        .where('status', isEqualTo: 'waiting')
        .where('category', isEqualTo: category)
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      final doc = snapshot.docs.first;
      await doc.reference.update({'status': 'ready', 'player2Id': user.id});
      return doc.id;
    }

    final gameId = _uuid.v4();
    await ref.doc(gameId).set({
      'status': 'waiting',
      'category': category,
      'player1Id': user.id,
      'createdAt': FieldValue.serverTimestamp(),
    });
    return gameId;
  }

  Future<void> createGame({
    required String gameId,
    required UserModel player1,
    required UserModel player2,
    required String category,
    required List<String> questionIds,
  }) async {
    await _rtdb.ref('games/$gameId').set({
      'status': 'playing',
      'category': category,
      'currentQuestion': 0,
      'questionIds': questionIds,
      'startedAt': rtdb.ServerValue.timestamp,
      'player1': {
        'userId': player1.id,
        'nickname': player1.nickname,
        'avatarUrl': player1.avatarUrl,
        'score': 0,
        'answers': [],
      },
      'player2': {
        'userId': player2.id,
        'nickname': player2.nickname,
        'avatarUrl': player2.avatarUrl,
        'score': 0,
        'answers': [],
      },
    });
  }

  Stream<GameModel> gameStream(String gameId) {
    return _rtdb.ref('games/$gameId').onValue.map((event) {
      final data = Map<String, dynamic>.from(event.snapshot.value as Map);
      return GameModel.fromMap(data, gameId);
    });
  }

  Stream<Map<String, dynamic>> lobbyStream(String gameId) {
    return _firestore
        .collection(AppConstants.lobbiesCollection)
        .doc(gameId)
        .snapshots()
        .map((doc) => doc.data() ?? {});
  }

  Future<void> submitAnswer({
    required String gameId,
    required String playerKey,
    required int answerIndex,
    required int secondsTaken,
    required bool isCorrect,
  }) async {
    int points = isCorrect ? AppConstants.baseScore : 0;
    if (isCorrect) {
      if (secondsTaken <= 3) {
        points += AppConstants.fastBonus1;
      } else if (secondsTaken <= 7) {
        points += AppConstants.fastBonus2;
      }
    } else {
      points = AppConstants.wrongPenalty;
    }

    final ref = _rtdb.ref('games/$gameId/$playerKey');

    await ref
        .child('score')
        .runTransaction(
          (v) => rtdb.Transaction.success(((v as int?) ?? 0) + points),
        );
    await ref.child('answers').runTransaction((v) {
      final list = List.from((v as List?) ?? [])..add(answerIndex);
      return rtdb.Transaction.success(list);
    });
  }
}
