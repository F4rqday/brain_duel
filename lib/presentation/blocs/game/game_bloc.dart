import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Events
abstract class GameEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GameStarted extends GameEvent {
  final String gameId;
  final String currentUserId;
  GameStarted({required this.gameId, required this.currentUserId});
  @override
  List<Object?> get props => [gameId, currentUserId];
}

// States
abstract class GameState extends Equatable {
  @override
  List<Object?> get props => [];
}

class GameInitial extends GameState {}

class GameLoading extends GameState {}

// Bloc
class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc() : super(GameInitial()) {
    on<GameStarted>((event, emit) async {
      emit(GameLoading());
    });
  }
}
