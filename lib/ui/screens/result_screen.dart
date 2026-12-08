import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impostor_game/config/theme/app_theme.dart';
import 'package:impostor_game/logic/game_provider.dart';
import 'package:impostor_game/ui/common/base_widgets.dart';
// Importamos el helper
import 'package:impostor_game/ui/common/ad_helper.dart';

class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key});

  void _restartGameNavigation(BuildContext context, WidgetRef ref) {
    ref.read(gameProvider.notifier).resetGame();
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameProvider);
    
    if (gameState.winner == WinnerTeam.none) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final isCrewWin = gameState.winner == WinnerTeam.crew;
    final ejected = gameState.ejectedPlayer;

    final mainColor = isCrewWin ? AppTheme.primary : AppTheme.secondary;
    
    final title = isCrewWin ? 'VICTORIA\nTRIPULANTES' : 'VICTORIA\nIMPOSTORES';
    final subtitle = isCrewWin 
        ? 'EL IMPOSTOR HA SIDO ELIMINADO' 
        : 'EL IMPOSTOR HA SOBREVIVIDO';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isCrewWin ? Icons.emoji_events : Icons.warning_amber_rounded,
                size: 100,
                color: mainColor,
              ),
              const SizedBox(height: 20),
              
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: mainColor,
                  letterSpacing: 2,
                  shadows: [
                    BoxShadow(color: mainColor.withOpacity(0.5), blurRadius: 20)
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 50),

              if (ejected != null)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Column(
                    children: [
                      const Text('JUGADOR EJECTADO:', style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 10),
                      Text(
                        ejected.name.toUpperCase(),
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        ejected.isImpostor ? '(ERA EL IMPOSTOR)' : '(ERA INOCENTE)',
                        style: TextStyle(
                          color: ejected.isImpostor ? AppTheme.secondary : AppTheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

              const Spacer(),

              // --- BOTÓN FINAL ---
              SizedBox(
                width: double.infinity,
                child: NeonButton(
                  text: 'JUGAR OTRA VEZ',
                  color: AppTheme.primary,
                  onPressed: () {
                    // Llamamos al helper.
                    // Si tiene anuncio, lo muestra y luego ejecuta el reinicio.
                    // Si no tiene anuncio, ejecuta el reinicio directamente.
                    AdHelper.showAdIfReady(
                      onComplete: () => _restartGameNavigation(context, ref),
                    );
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
}