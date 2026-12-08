
import 'package:equatable/equatable.dart';

class Player extends Equatable {
  final String id;
  final String name;
  final bool isImpostor;
  final bool isDead;
  final int voteCount;

  const Player({
    required this.id,
    required this.name,
    required this.isImpostor,
    this.isDead = false,
    this.voteCount = 0,
  });

  /// Crea una copia del jugador con los campos modificados
  Player copyWith({
    String? id,
    String? name,
    bool? isImpostor,
    bool? isDead,
    int? voteCount,
  }) {
    return Player(
      id: id ?? this.id,
      name: name ?? this.name,
      isImpostor: isImpostor ?? this.isImpostor,
      isDead: isDead ?? this.isDead,
      voteCount: voteCount ?? this.voteCount,
    );
  }

  @override
  List<Object> get props => [id, name, isImpostor, isDead, voteCount];
}
