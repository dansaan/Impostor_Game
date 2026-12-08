import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'package:impostor_game/data/word_repository.dart';
import 'package:impostor_game/models/player.dart';
import 'package:impostor_game/models/topic.dart';

enum GamePhase { setup, reveal, playing, voting, roundResult, end }
enum WinnerTeam { none, crew, impostor }

class GameState extends Equatable {
  final GamePhase phase;
  final List<Player> players;
  final TopicPair? currentTopic;
  final int currentPlayerIndex;
  final Player? ejectedPlayer;
  final WinnerTeam winner;
  
  // Configuración para saber si usamos palabra falsa o no
  final bool useFakeWord; 
  
  // NUEVO: Nombre del jugador que empieza a hablar
  final String? playerWhoStarts;

  const GameState({
    this.phase = GamePhase.setup,
    this.players = const [],
    this.currentTopic,
    this.currentPlayerIndex = 0,
    this.ejectedPlayer,
    this.winner = WinnerTeam.none,
    this.useFakeWord = false, 
    this.playerWhoStarts, // Inicializado a null
  });

  GameState copyWith({
    GamePhase? phase,
    List<Player>? players,
    TopicPair? currentTopic,
    int? currentPlayerIndex,
    Player? ejectedPlayer,
    WinnerTeam? winner,
    bool? useFakeWord,
    String? playerWhoStarts,
  }) {
    return GameState(
      phase: phase ?? this.phase,
      players: players ?? this.players,
      currentTopic: currentTopic ?? this.currentTopic,
      currentPlayerIndex: currentPlayerIndex ?? this.currentPlayerIndex,
      ejectedPlayer: ejectedPlayer ?? this.ejectedPlayer,
      winner: winner ?? this.winner,
      useFakeWord: useFakeWord ?? this.useFakeWord,
      playerWhoStarts: playerWhoStarts ?? this.playerWhoStarts,
    );
  }

  @override
  List<Object?> get props => [
        phase, 
        players, 
        currentTopic, 
        currentPlayerIndex, 
        ejectedPlayer, 
        winner, 
        useFakeWord,
        playerWhoStarts // Añadido para comparación
      ];
}

class GameNotifier extends StateNotifier<GameState> {
  final WordRepository _repository;
  final Uuid _uuid = const Uuid();

  GameNotifier(this._repository) : super(const GameState());

  List<String> getAvailableCategories() {
    return _repository.getCategories();
  }

  void addPlayer(String name) {
    final player = Player(id: _uuid.v4(), name: name, isImpostor: false);
    state = state.copyWith(players: [...state.players, player]);
  }

  void removePlayer(String id) {
    state = state.copyWith(
      players: state.players.where((p) => p.id != id).toList(),
    );
  }

  void startGame(int impostorCount, String category, bool useFakeWord) {
    if (state.players.length < 3) return;

    final topics = _repository.getTopics(category);
    final safeTopics = topics.isEmpty ? _repository.getTopics('ALEATORIO') : topics;
    final topic = safeTopics[Random().nextInt(safeTopics.length)];

    final players = List<Player>.from(state.players)..shuffle();
    
    final Set<int> impostorIndices = {};
    while (impostorIndices.length < impostorCount) {
      impostorIndices.add(Random().nextInt(players.length));
    }

    final assignedPlayers = players.asMap().entries.map((entry) {
      final index = entry.key;
      final player = entry.value;
      return player.copyWith(
        isImpostor: impostorIndices.contains(index),
        isDead: false,
        voteCount: 0,
      );
    }).toList();

    // NUEVO: Elegimos quién empieza hablando (aleatorio entre todos)
    final startingPlayerName = assignedPlayers[Random().nextInt(assignedPlayers.length)].name;

    state = state.copyWith(
      phase: GamePhase.reveal,
      players: assignedPlayers,
      currentTopic: topic,
      currentPlayerIndex: 0,
      winner: WinnerTeam.none,
      ejectedPlayer: null,
      useFakeWord: useFakeWord,
      playerWhoStarts: startingPlayerName, // Guardamos quién empieza
    );
  }

  void nextTurn() {
    if (state.phase == GamePhase.reveal) {
      if (state.currentPlayerIndex < state.players.length - 1) {
        state = state.copyWith(
          currentPlayerIndex: state.currentPlayerIndex + 1,
        );
      } else {
        state = state.copyWith(phase: GamePhase.voting, currentPlayerIndex: 0);
      }
    }
  }

  void voteOut(String playerId) {
    final updatedPlayers = state.players.map((p) {
      if (p.id == playerId) return p.copyWith(isDead: true);
      return p;
    }).toList();

    final ejected = updatedPlayers.firstWhere((p) => p.id == playerId);
    final aliveImpostors = updatedPlayers.where((p) => !p.isDead && p.isImpostor).length;
    final aliveCrew = updatedPlayers.where((p) => !p.isDead && !p.isImpostor).length;

    if (aliveImpostors == 0) {
      state = state.copyWith(players: updatedPlayers, ejectedPlayer: ejected, phase: GamePhase.end, winner: WinnerTeam.crew);
    } else if (aliveImpostors >= aliveCrew) {
      state = state.copyWith(players: updatedPlayers, ejectedPlayer: ejected, phase: GamePhase.end, winner: WinnerTeam.impostor);
    } else {
      state = state.copyWith(players: updatedPlayers, ejectedPlayer: ejected, phase: GamePhase.roundResult, winner: WinnerTeam.none);
    }
  }

  void continueGame() {
    if (state.phase == GamePhase.roundResult) {
      state = state.copyWith(phase: GamePhase.voting, ejectedPlayer: null);
    }
  }

  void resetGame() {
    final resetPlayers = state.players
        .map((p) => p.copyWith(isImpostor: false, isDead: false, voteCount: 0))
        .toList();

    state = state.copyWith(
      phase: GamePhase.setup,
      players: resetPlayers,
      currentTopic: null,
      currentPlayerIndex: 0,
      winner: WinnerTeam.none,
      ejectedPlayer: null,
      playerWhoStarts: null, // Limpiamos el jugador inicial
    );
  }
}

final gameProvider = StateNotifierProvider<GameNotifier, GameState>((ref) {
  return GameNotifier(WordRepository());
});