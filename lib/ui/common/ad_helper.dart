import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdHelper {
  static InterstitialAd? _interstitialAd;
  static bool _isLoading = false;

  // IDs de Prueba Oficiales
  static final String _adUnitId = Platform.isAndroid
      ? 'ca-app-pub-3940256099942544/1033173712'
      : 'ca-app-pub-3940256099942544/4411468910';

  /// Carga el anuncio en segundo plano (llamar en Votación)
  static void preloadAd() {
    if (_interstitialAd != null || _isLoading) return; // Ya tenemos uno o está cargando

    _isLoading = true;
    InterstitialAd.load(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          print("✅ Anuncio Intersticial cargado en segundo plano");
          _interstitialAd = ad;
          _isLoading = false;
        },
        onAdFailedToLoad: (err) {
          print("❌ Fallo cargando anuncio: ${err.message}");
          _interstitialAd = null;
          _isLoading = false;
        },
      ),
    );
  }

  /// Muestra el anuncio si está listo. Si no, ejecuta onComplete directamente.
  static void showAdIfReady({required VoidCallback onComplete}) {
    if (_interstitialAd == null) {
      print("⚠️ El anuncio no estaba listo, pasamos directamente.");
      onComplete();
      return;
    }

    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null; // Limpiamos variable
        onComplete(); // Al cerrar el anuncio, continuamos
      },
      onAdFailedToShowFullScreenContent: (ad, err) {
        ad.dispose();
        _interstitialAd = null;
        onComplete(); // Si falla, continuamos igual
      },
    );

    _interstitialAd!.show();
    _interstitialAd = null; // Evitar doble uso
  }
}