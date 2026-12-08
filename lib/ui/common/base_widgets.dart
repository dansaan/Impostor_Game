import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // NECESARIO PARA VIBRACIÓN
import 'package:impostor_game/config/theme/app_theme.dart';

/// Botón con estilo Neón y efecto de brillo (Glow)
class NeonButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color color;

  const NeonButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = AppTheme.primary,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: isEnabled
            ? [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ]
            : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onPressed == null 
            ? null 
            : () {
                // AÑADIMOS VIBRACIÓN AQUÍ
                HapticFeedback.lightImpact(); 
                onPressed!();
              },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            decoration: BoxDecoration(
              border: Border.all(
                color: isEnabled ? color : Colors.grey.withOpacity(0.3),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(8),
              color: isEnabled ? color.withOpacity(0.1) : Colors.transparent,
            ),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isEnabled ? color : Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Campo de texto con bordes Neón
class NeonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final VoidCallback? onSubmitted;

  const NeonTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      cursorColor: AppTheme.primary,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppTheme.primary.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppTheme.primary, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        fillColor: AppTheme.surface,
        filled: true,
      ),
      onSubmitted: (_) => onSubmitted?.call(),
    );
  }
}