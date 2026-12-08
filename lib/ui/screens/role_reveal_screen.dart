import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impostor_game/config/theme/app_theme.dart';
import 'package:impostor_game/logic/game_provider.dart';
import 'package:impostor_game/ui/common/base_widgets.dart';
import 'package:impostor_game/ui/screens/vote_screen.dart';

class RoleRevealScreen extends ConsumerStatefulWidget {
  const RoleRevealScreen({super.key});

  @override
  ConsumerState<RoleRevealScreen> createState() => _RoleRevealScreenState();
}

class _RoleRevealScreenState extends ConsumerState<RoleRevealScreen> {
  bool _isSecretVisible = false;

  void _handleNext() {
    final gameState = ref.read(gameProvider);
    final isLastPlayer = gameState.currentPlayerIndex == gameState.players.length - 1;

    if (isLastPlayer) {
      // --- ES EL ÚLTIMO JUGADOR: MOSTRAR QUIÉN EMPIEZA ---
      _showStarterDialog(context, gameState.playerWhoStarts);
    } else {
      // --- NO ES EL ÚLTIMO: SIGUIENTE TURNO NORMAL ---
      setState(() {
        _isSecretVisible = false;
      });
      ref.read(gameProvider.notifier).nextTurn();
    }
  }

  // Función para mostrar el popup del jugador inicial
  void _showStarterDialog(BuildContext context, String? starterName) {
    showDialog(
      context: context,
      barrierDismissible: false, // Obliga a pulsar el botón
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E), // Fondo oscuro
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppTheme.primary, width: 2),
          ),
          title: const Text(
            '¡EMPIEZA EL DEBATE!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.primary,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Para romper el hielo, empieza hablando:',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 20),
              Text(
                starterName?.toUpperCase() ?? "ALGUIEN",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.secondary, // Color destacado
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    ref.read(gameProvider.notifier).nextTurn();
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: AppTheme.primary.withOpacity(0.2),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  ),
                  child: const Text(
                    '¡VAMOS!',
                    style: TextStyle(
                      fontSize: 18, 
                      color: AppTheme.primary,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameProvider);

    // Navegación automática a votación
    ref.listen<GameState>(gameProvider, (previous, next) {
      if (next.phase == GamePhase.voting) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const VoteScreen()),
        );
      }
    });

    final currentPlayer = gameState.players[gameState.currentPlayerIndex];
    final topic = gameState.currentTopic;
    final useFakeWord = gameState.useFakeWord;

    // Calculamos qué palabra mostrar (aunque luego la ocultemos si no hace falta)
    String wordToShow;
    if (currentPlayer.isImpostor) {
      wordToShow = useFakeWord ? (topic?.fakeWord ?? '???') : '';
    } else {
      wordToShow = topic?.realWord ?? '???';
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Indicador de progreso
              Text(
                'JUGADOR ${gameState.currentPlayerIndex + 1}/${gameState.players.length}',
                style: const TextStyle(color: Colors.grey, letterSpacing: 2),
              ),
              const SizedBox(height: 40),

              // Contenido cambiante (Oculto / Visible)
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: _isSecretVisible
                      ? _buildSecretContent(
                          currentPlayer,
                          wordToShow,
                          useFakeWord,
                        )
                      : _buildHiddenContent(currentPlayer.name),
                ),
              ),

              // Botón de acción
              SizedBox(
                width: double.infinity,
                child: NeonButton(
                  text: _isSecretVisible
                      ? 'ENTENDIDO'
                      : 'VER MI ROL',
                  color: _isSecretVisible
                      ? AppTheme.secondary
                      : AppTheme.primary,
                  onPressed: () {
                    if (_isSecretVisible) {
                      _handleNext();
                    } else {
                      setState(() {
                        _isSecretVisible = true;
                      });
                    }
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // --- PANTALLA "PÁSALE EL MÓVIL A..." ---
  Widget _buildHiddenContent(String playerName) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      key: const ValueKey('hidden'),
      children: [
        const Icon(Icons.visibility_off, size: 80, color: Colors.grey),
        const SizedBox(height: 30),
        const Text(
          'PÁSALE EL MÓVIL A:',
          style: TextStyle(fontSize: 16, color: Colors.white70),
        ),
        const SizedBox(height: 10),
        Text(
          playerName.toUpperCase(),
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: AppTheme.primary,
            shadows: [
              BoxShadow(
                color: AppTheme.primary,
                blurRadius: 20,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- PANTALLA DE REVELACIÓN DE ROL ---
  Widget _buildSecretContent(dynamic player, String word, bool useFakeWord) {
    final isImpostor = player.isImpostor;

    final roleTitle = isImpostor ? 'ERES EL IMPOSTOR' : 'ERES TRIPULANTE';
    final roleColor = isImpostor ? AppTheme.secondary : AppTheme.primary;
    final icon = isImpostor ? Icons.person_off : Icons.verified_user;

    String subTitle;
    if (isImpostor) {
      if (useFakeWord) {
        subTitle = 'Tu palabra falsa para engañar es:';
      } else {
        subTitle = '¡No tienes pista! Adivina de qué hablan.';
      }
    } else {
      subTitle = 'La palabra secreta del grupo es:';
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      key: const ValueKey('visible'),
      children: [
        Icon(icon, size: 80, color: roleColor),
        const SizedBox(height: 20),

        // TÍTULO DEL ROL
        Text(
          roleTitle,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: roleColor,
            letterSpacing: 1.5,
            shadows: [
              BoxShadow(color: roleColor.withOpacity(0.5), blurRadius: 15),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // Instrucción
        Text(
          subTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),

        const SizedBox(height: 30),

        // --- CAJA DE LA PALABRA ---
        // LÓGICA: Solo la mostramos si NO eres impostor, O si eres impostor PERO tienes palabra falsa activada
        if (!isImpostor || useFakeWord)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            decoration: BoxDecoration(
              border: Border.all(color: roleColor, width: 2),
              borderRadius: BorderRadius.circular(16),
              color: Colors.black.withOpacity(0.6),
              boxShadow: [
                BoxShadow(color: roleColor.withOpacity(0.2), blurRadius: 20),
              ],
            ),
            child: Column(
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    word.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 3,
                    ),
                  ),
                ),

                if (isImpostor && useFakeWord)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      '(Miente con esto)',
                      style: TextStyle(
                        color: AppTheme.secondary.withOpacity(0.8),
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}