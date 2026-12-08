import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Paleta de colores Cyberpunk
  static const Color bg = Color(0xFF050511); // Casi negro
  static const Color primary = Color(0xFF00F0FF); // Cian Neón
  static const Color secondary = Color(0xFFFF0099); // Magenta Neón
  static const Color surface = Color(0xFF121225); // Gris azulado oscuro

  static ThemeData get theme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: bg,
      // Definimos el esquema de colores principal
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        surface: surface,
        background: bg,
      ),
      // Aplicamos la fuente Orbitron a toda la app
      textTheme: GoogleFonts.orbitronTextTheme(ThemeData.dark().textTheme),
    );
  }
}
