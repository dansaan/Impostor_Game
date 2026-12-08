import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // NECESARIO PARA PANTALLA COMPLETA
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart'; // NECESARIO PARA ADS
import 'package:impostor_game/config/theme/app_theme.dart';
import 'package:impostor_game/ui/screens/home_screen.dart'; 

void main() async {
  // 1. Aseguramos que el motor de Flutter está listo
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inicializamos los anuncios
  MobileAds.instance.initialize();

  // 3. ACTIVAMOS EL MODO INMERSIVO (Oculta barras de estado y navegación)
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  
  // 4. Bloqueamos la rotación (solo vertical)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const ProviderScope(child: ImpostorApp()));
}

class ImpostorApp extends StatelessWidget {
  const ImpostorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Impostor',
      
      // --- CORRECCIÓN AQUÍ ---
      // Usamos el getter 'theme' tal cual está en tu archivo app_theme.dart
      theme: AppTheme.theme, 
      
      home: const HomeScreen(),
    );
  }
}