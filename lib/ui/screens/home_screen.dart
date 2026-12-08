import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impostor_game/ui/common/base_widgets.dart';
import 'package:impostor_game/config/theme/app_theme.dart';
import 'package:impostor_game/logic/game_provider.dart';
import 'package:impostor_game/ui/screens/role_reveal_screen.dart';
import 'package:impostor_game/ui/common/banner_ad_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _nameController = TextEditingController();

  int _impostorCount = 1;
  String _selectedCategory = 'ALEATORIO';
  bool _useFakeWord = false;

  void _addPlayer() {
    final name = _nameController.text.trim();
    if (name.isNotEmpty) {
      ref.read(gameProvider.notifier).addPlayer(name);
      _nameController.clear();
      HapticFeedback.selectionClick();
    }
  }

  void _openStore() async {
    final Uri url = Uri.parse('market://details?id=com.example.impostor_game');
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {}
    } catch (e) {
      debugPrint('Error abriendo tienda: $e');
    }
  }

  void _showTutorial() {
    HapticFeedback.mediumImpact();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppTheme.primary, width: 2),
        ),
        title: const Text(
          'CÓMO JUGAR',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppTheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TutorialStep(
              icon: Icons.phone_android,
              text: '1. Pasad el móvil para ver vuestra palabra secreta.',
            ),
            _TutorialStep(
              icon: Icons.face,
              text: '2. Los Tripulantes tienen la misma palabra.',
            ),
            _TutorialStep(
              icon: Icons.person_off,
              text:
                  '3. El Impostor tiene una pista falsa (Fácil) o ninguna (Difícil).',
            ),
            _TutorialStep(
              icon: Icons.record_voice_over,
              text: '4. Describid vuestra palabra sin ser obvios.',
            ),
            _TutorialStep(
              icon: Icons.how_to_vote,
              text: '5. ¡Votad y expulsad al impostor!',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              '¡ENTENDIDO!',
              style: TextStyle(color: AppTheme.secondary, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  // --- NUEVA LÓGICA DE SALIDA ---
  Future<bool> _onWillPop() async {
    return (await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppTheme.surface,
            title: const Text('¿SALIR?', style: TextStyle(color: Colors.white)),
            content: const Text(
              '¿Quieres cerrar la aplicación?',
              style: TextStyle(color: Colors.white70),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text(
                  'NO',
                  style: TextStyle(color: AppTheme.primary),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text(
                  'SÍ',
                  style: TextStyle(color: AppTheme.secondary),
                ),
              ),
            ],
          ),
        )) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameProvider);
    final notifier = ref.read(gameProvider.notifier);
    final players = gameState.players;

    final canStart = players.length >= 3;

    int maxImpostors = (players.length / 2).floor();
    if (maxImpostors < 1) maxImpostors = 1;
    if (_impostorCount > maxImpostors) _impostorCount = maxImpostors;
    if (_impostorCount < 1) _impostorCount = 1;

    ref.listen<GameState>(gameProvider, (previous, next) {
      if (next.phase == GamePhase.reveal) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const RoleRevealScreen()),
        );
      }
    });

    final categories = notifier.getAvailableCategories();

    // --- ENVOLVEMOS EL SCAFFOLD EN WILLPOPSCOPE ---
    return WillPopScope(
      onWillPop: _onWillPop, // Llama a la ventanita de confirmación
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: const Text('CONFIGURACIÓN'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.star, color: Colors.yellow),
            onPressed: _openStore,
            tooltip: 'Valóranos',
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.help_outline, color: AppTheme.primary),
              onPressed: _showTutorial,
              tooltip: 'Ayuda',
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: NeonTextField(
                      controller: _nameController,
                      hint: 'Nombre del jugador',
                      onSubmitted: _addPlayer,
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: _addPlayer,
                    icon: const Icon(
                      Icons.add_circle,
                      color: AppTheme.primary,
                      size: 40,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Expanded(
                child: players.isEmpty
                    ? Center(
                        child: Text(
                          'Añade al menos 3 jugadores...',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: players.length,
                        itemBuilder: (context, index) {
                          final player = players[index];
                          return Card(
                            color: AppTheme.surface,
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                color: AppTheme.primary.withOpacity(0.3),
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ListTile(
                              leading: const Icon(
                                Icons.person,
                                color: AppTheme.primary,
                              ),
                              title: Text(
                                player.name,
                                style: const TextStyle(color: Colors.white),
                              ),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: AppTheme.secondary,
                                ),
                                onPressed: () {
                                  ref
                                      .read(gameProvider.notifier)
                                      .removePlayer(player.id);
                                  HapticFeedback.selectionClick();
                                },
                              ),
                            ),
                          );
                        },
                      ),
              ),

              const Divider(color: Colors.grey),

              // --- CATEGORÍAS ---
              const SizedBox(height: 10),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "CATEGORÍA:",
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = _selectedCategory == category;
                    final isRandom = category == 'ALEATORIO';

                    return GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (isRandom
                                    ? AppTheme.secondary
                                    : AppTheme.primary)
                              : Colors.transparent,
                          border: Border.all(
                            color: isSelected
                                ? (isRandom
                                      ? AppTheme.secondary
                                      : AppTheme.primary)
                                : Colors.grey.withOpacity(0.5),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color:
                                        (isRandom
                                                ? AppTheme.secondary
                                                : AppTheme.primary)
                                            .withOpacity(0.4),
                                    blurRadius: 10,
                                    spreadRadius: 1,
                                  ),
                                ]
                              : [],
                        ),
                        child: Center(
                          child: Text(
                            isRandom ? 'ALEATORIO 🎲' : category,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.grey,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 15),

              // --- OPCIÓN PISTA ---
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white10),
                ),
                child: SwitchListTile(
                  title: const Text(
                    "PISTA PARA IMPOSTOR",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    _useFakeWord
                        ? "Impostor ve palabra falsa"
                        : "Impostor tiene que adivinar",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  value: _useFakeWord,
                  activeColor: AppTheme.secondary,
                  onChanged: (val) {
                    HapticFeedback.selectionClick();
                    setState(() => _useFakeWord = val);
                  },
                ),
              ),

              const SizedBox(height: 15),

              // --- IMPOSTORES ---
              if (players.length >= 3) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "IMPOSTORES:",
                      style: TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.primary),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.remove, color: AppTheme.primary),
                        onPressed: _impostorCount > 1
                            ? () {
                                setState(() => _impostorCount--);
                                HapticFeedback.selectionClick();
                              }
                            : null,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Text(
                      '$_impostorCount',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.primary),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.add, color: AppTheme.primary),
                        onPressed: _impostorCount < maxImpostors
                            ? () {
                                setState(() => _impostorCount++);
                                HapticFeedback.selectionClick();
                              }
                            : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],

              // --- START ---
              SizedBox(
                width: double.infinity,
                child: NeonButton(
                  text: 'INICIAR PARTIDA',
                  onPressed: canStart
                      ? () => ref
                            .read(gameProvider.notifier)
                            .startGame(
                              _impostorCount,
                              _selectedCategory,
                              _useFakeWord,
                            )
                      : null,
                  color: AppTheme.secondary,
                ),
              ),

              const SizedBox(height: 20),
              const BannerAdWidget(),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _TutorialStep extends StatelessWidget {
  final IconData icon;
  final String text;

  const _TutorialStep({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.secondary, size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
