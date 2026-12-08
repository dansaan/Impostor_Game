import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impostor_game/config/theme/app_theme.dart';
import 'package:impostor_game/logic/game_provider.dart';
import 'package:impostor_game/ui/common/base_widgets.dart';

class RoundResultScreen extends ConsumerWidget {
  const RoundResultScreen({super.key});

  // --- LÓGICA DE SALIDA SEGURA (Igual que en Votación) ---
  Future<bool> _onWillPop(BuildContext context, WidgetRef ref) async {
    // Si le dan a atrás aquí, es mejor volver a la votación o salir del juego.
    // Como la fase del juego sigue siendo 'roundResult', volver atrás podría romper la lógica.
    // Lo mejor es preguntar si quieren salir de la partida.
    return (await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surface,
        title: const Text('¿ABANDONAR?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text('¿Quieres salir al menú principal?', style: TextStyle(color: Colors.white70)),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('CANCELAR', style: TextStyle(color: AppTheme.primary)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
              ref.read(gameProvider.notifier).resetGame();
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: const Text('SALIR', style: TextStyle(color: AppTheme.secondary, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    )) ?? false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameProvider);
    final ejected = gameState.ejectedPlayer;

    if (ejected == null) return const SizedBox(); // Por seguridad

    // Contamos cuántos impostores quedan vivos para dar info extra
    final remainingImpostors = gameState.players
        .where((p) => !p.isDead && p.isImpostor)
        .length;

    return WillPopScope(
      onWillPop: () => _onWillPop(context, ref),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'JUGADOR EXPULSADO',
                  style: TextStyle(color: Colors.white70, letterSpacing: 2),
                ),
                const SizedBox(height: 20),
                
                // NOMBRE DEL EXPULSADO
                Text(
                  ejected.name.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 40, 
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [BoxShadow(color: Colors.white24, blurRadius: 10)],
                  ),
                ),
                const SizedBox(height: 40),

                // REVELACIÓN DE IDENTIDAD
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: ejected.isImpostor ? AppTheme.secondary : AppTheme.primary,
                      width: 2
                    ),
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.black26,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        ejected.isImpostor ? Icons.person_off : Icons.verified_user,
                        size: 80,
                        color: ejected.isImpostor ? AppTheme.secondary : AppTheme.primary,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        ejected.isImpostor 
                          ? 'ERA UN IMPOSTOR' 
                          : 'ERA INOCENTE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: ejected.isImpostor ? AppTheme.secondary : AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                
                // INFO DE ESTADO
                Text(
                  'Quedan $remainingImpostors impostor(es)',
                  style: const TextStyle(color: Colors.grey, fontSize: 16, fontStyle: FontStyle.italic),
                ),

                const Spacer(),

                // BOTÓN CONTINUAR
                SizedBox(
                  width: double.infinity,
                  child: NeonButton(
                    text: 'CONTINUAR JUGANDO',
                    color: Colors.white,
                    onPressed: () {
                      // Avisamos al provider para que pase a la siguiente ronda (o votación)
                      ref.read(gameProvider.notifier).continueGame();
                      // Cerramos esta pantalla para volver a la anterior (VoteScreen) que se refrescará
                      Navigator.of(context).pop(); 
                    },
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}