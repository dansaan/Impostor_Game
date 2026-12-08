import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impostor_game/config/theme/app_theme.dart';
import 'package:impostor_game/logic/game_provider.dart';
import 'package:impostor_game/ui/common/base_widgets.dart';
import 'package:impostor_game/ui/screens/result_screen.dart';
import 'package:impostor_game/ui/screens/round_result_screen.dart';
// IMPORTANTE: Importamos el helper
import 'package:impostor_game/ui/common/ad_helper.dart';

class VoteScreen extends ConsumerStatefulWidget {
  const VoteScreen({super.key});

  @override
  ConsumerState<VoteScreen> createState() => _VoteScreenState();
}

class _VoteScreenState extends ConsumerState<VoteScreen> {
  String? _selectedPlayerId;

  @override
  void initState() {
    super.initState();
    // --- AQUÍ ESTÁ LA MAGIA ---
    // Empezamos a descargar el anuncio mientras la gente vota
    AdHelper.preloadAd(); 
  }

  Future<bool> _onWillPop() async {
    return (await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppTheme.primary, width: 2)),
        title: const Text('¿ABANDONAR?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text('Si sales ahora se cancelará la partida actual.', style: TextStyle(color: Colors.white70)),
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
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameProvider);
    final alivePlayers = gameState.players.where((p) => !p.isDead).toList();

    ref.listen<GameState>(gameProvider, (previous, next) {
      if (next.phase == GamePhase.roundResult) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const RoundResultScreen()),
        );
        setState(() {
          _selectedPlayerId = null;
        });
      }
      if (next.phase == GamePhase.end) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const ResultScreen()),
        );
      }
    });

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('F A S E   D E   V O T A C I Ó N'),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text(
                '¿QUIÉN ES EL IMPOSTOR?',
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
              const SizedBox(height: 20),
              
              Expanded(
                child: ListView.builder(
                  itemCount: alivePlayers.length,
                  itemBuilder: (context, index) {
                    final player = alivePlayers[index];
                    final isSelected = _selectedPlayerId == player.id;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedPlayerId = player.id;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isSelected 
                              ? AppTheme.primary.withOpacity(0.2) 
                              : AppTheme.surface,
                          border: Border.all(
                            color: isSelected ? AppTheme.primary : Colors.transparent,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: isSelected ? [
                            BoxShadow(color: AppTheme.primary.withOpacity(0.3), blurRadius: 8)
                          ] : [],
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.person,
                              color: isSelected ? AppTheme.primary : Colors.grey,
                              size: 30,
                            ),
                            const SizedBox(width: 15),
                            Text(
                              player.name.toUpperCase(),
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.white70,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const Spacer(),
                            if (isSelected)
                              const Icon(Icons.check_circle, color: AppTheme.primary),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
              
              SizedBox(
                width: double.infinity,
                child: NeonButton(
                  text: 'EJECTAR JUGADOR',
                  color: AppTheme.secondary,
                  onPressed: _selectedPlayerId != null
                      ? () {
                          ref.read(gameProvider.notifier).voteOut(_selectedPlayerId!);
                        }
                      : null,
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