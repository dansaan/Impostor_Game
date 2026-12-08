<div align="center">

<img src="assets/icon/icon.png" alt="Impostor Game" width="140" />

# 🕵️ Impostor Game

**Un juego de deducción social para jugar con los colegas pasándose un solo móvil.**

¿Quién de vosotros no conoce la palabra secreta? Descríbela, sospecha, vota… y expulsa al impostor.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![AdMob](https://img.shields.io/badge/Google%20AdMob-EA4335?style=for-the-badge&logo=googleads&logoColor=white)
![GitHub Copilot](https://img.shields.io/badge/GitHub%20Copilot-000000?style=for-the-badge&logo=githubcopilot&logoColor=white)

</div>

---

## 📖 Sobre el proyecto

Este proyecto nació con dos objetivos muy claros:

1. 🎉 **Tener nuestro propio juego del impostor** para echar partidas con mis colegas en quedadas, sin depender de apps llenas de cosas que no usábamos.
2. 📚 **Aprender desarrollo de apps Android de verdad**, de principio a fin: desde la lógica del juego hasta dejar la app lista para publicar.

Lo desarrollé con la ayuda de **GitHub Copilot** como compañero de programación, usándolo para avanzar más rápido, resolver dudas y entender conceptos nuevos sobre la marcha.

También quise aprender **cómo se monetiza una app**, así que integré **Google AdMob** (banners e intersticiales) para ver en la práctica cómo funcionan los anuncios en una app móvil.

---

## 🎮 Cómo se juega

| Paso | |
|:---:|---|
| 📱 | **Pasad el móvil** de uno en uno: cada jugador ve su palabra secreta en privado. |
| 👥 | Los **Tripulantes** comparten la misma palabra. |
| 🕵️ | El **Impostor** recibe una palabra parecida pero falsa *(modo fácil)* o **ninguna** *(modo difícil)*. |
| 🗣️ | Por turnos, cada uno **describe su palabra** sin ser demasiado obvio. La app elige al azar quién empieza. |
| 🗳️ | **Votad** a quien creáis que es el impostor y expulsadlo. |
| 🏆 | Ganan los Tripulantes si echan a todos los impostores. Gana el Impostor si iguala en número a los Tripulantes. |

---

## ✨ Características

- 👫 **Mínimo 3 jugadores**, sin límite práctico: añade y quita nombres fácilmente.
- 🕵️‍♂️ **Uno o varios impostores** por partida (hasta la mitad de los jugadores).
- 💡 **Pista opcional para el impostor**: con palabra falsa parecida o sin ninguna pista.
- 🗂️ **Casi 500 parejas de palabras** repartidas en 5 categorías:

  | 🐾 Animales | 🍕 Comida | ⚽ Deportes | 🎮 Games | 📺 Streamers |
  |:---:|:---:|:---:|:---:|:---:|
  | 100 | 100 | 100 | 90 | 100 |

  …y un modo **Aleatorio** que mezcla todas.
- 🔁 **Varias rondas de votación** hasta que haya un ganador.
- 🌌 **Estética cyberpunk** con animaciones, fuentes de Google Fonts y vibración háptica.
- 🚀 **Icono y pantalla de carga propios** generados automáticamente.

---

## 💰 Monetización con Google AdMob

Una de las cosas que más quería aprender era cómo se integran los anuncios en una app real:

- **Banner** en la pantalla principal (`lib/ui/common/banner_ad_widget.dart`).
- **Anuncio intersticial** al terminar la partida (`lib/ui/common/ad_helper.dart`).
  - Se **precarga en segundo plano** durante la votación para que no haya esperas.
  - Si no ha cargado a tiempo o falla, la partida **continúa sin bloquear al jugador**.

> ℹ️ El repositorio usa los **IDs de prueba oficiales de Google**, así que no genera ingresos reales y es seguro para desarrollar.

---

## 🛠️ Tecnologías

| Herramienta | Para qué |
|---|---|
| [Flutter](https://flutter.dev) + Dart | Framework de la app |
| [Riverpod](https://riverpod.dev) | Gestión del estado de la partida |
| [flutter_animate](https://pub.dev/packages/flutter_animate) | Animaciones |
| [google_fonts](https://pub.dev/packages/google_fonts) | Tipografías |
| [google_mobile_ads](https://pub.dev/packages/google_mobile_ads) | Anuncios de AdMob |
| [url_launcher](https://pub.dev/packages/url_launcher) | Abrir la ficha de la tienda para valorar la app |
| [flutter_launcher_icons](https://pub.dev/packages/flutter_launcher_icons) / [flutter_native_splash](https://pub.dev/packages/flutter_native_splash) | Icono y pantalla de carga |
| GitHub Copilot | Asistente de programación durante todo el desarrollo |

---

## 📂 Estructura del proyecto

```
lib/
├── main.dart                  # Punto de entrada (inicializa AdMob)
├── config/
│   ├── router/                # Navegación entre pantallas
│   └── theme/                 # Colores y estilo cyberpunk
├── data/
│   └── word_repository.dart   # Banco de palabras por categoría
├── logic/
│   └── game_provider.dart     # Reglas y estado del juego (Riverpod)
├── models/                    # Player y TopicPair
└── ui/
    ├── common/                # Widgets reutilizables y anuncios
    └── screens/               # Inicio, revelar rol, votación y resultados
```

---

## 🚀 Ejecutarlo en local

Necesitas tener instalado el [SDK de Flutter](https://docs.flutter.dev/get-started/install) (Dart `^3.10.4`).

```bash
git clone https://github.com/dansaan/Impostor_Game.git
cd Impostor_Game
flutter pub get
flutter run
```

> 🔐 Para generar un APK/AAB de **release** firmado necesitas tu propio `android/key.properties` y tu keystore. No están en el repositorio a propósito.

---

## 🧠 Qué he aprendido

- Estructurar una app Flutter por capas (datos, lógica, UI).
- Gestionar el estado de un juego por fases con **Riverpod**.
- Integrar **AdMob**: banners, intersticiales, precarga y manejo de errores.
- Personalizar **icono, splash screen y firma** de una app Android para publicarla.
- Programar junto a una IA como **GitHub Copilot** sin dejar de entender lo que hace cada parte del código.

---

<div align="center">

Hecho con ☕ y muchas partidas de prueba con los colegas.

</div>
