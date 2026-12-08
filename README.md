<div align="center">

<img src="assets/icon/icon.png" alt="Impostor Game" width="120" />

# Impostor Game

Aplicación móvil de deducción social desarrollada con Flutter como proyecto personal de aprendizaje.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Plataforma-Android-3DDC84?logo=android&logoColor=white)
![Estado](https://img.shields.io/badge/Estado-Finalizado-lightgrey)

</div>

---

## Índice

1. [Descripción](#descripción)
2. [Objetivos del proyecto](#objetivos-del-proyecto)
3. [Funcionalidades](#funcionalidades)
4. [Arquitectura y tecnologías](#arquitectura-y-tecnologías)
5. [Monetización](#monetización)
6. [Instalación y ejecución](#instalación-y-ejecución)
7. [Metodología y uso de IA](#metodología-y-uso-de-ia)
8. [Resultados de aprendizaje](#resultados-de-aprendizaje)
9. [Limitaciones y trabajo futuro](#limitaciones-y-trabajo-futuro)

---

## Descripción

**Impostor Game** es un juego de deducción social para grupos que se juega pasando un único dispositivo entre los participantes. Al comienzo de cada partida, todos los jugadores reciben la misma palabra secreta salvo uno o varios *impostores*, que reciben una palabra parecida o ninguna. Por turnos, cada jugador describe su palabra y, tras el debate, el grupo vota para expulsar a quien considera el impostor.

El proyecto surgió de una necesidad real: disponer de una versión propia del juego para jugar con amigos. A partir de ahí lo planteé como un ejercicio práctico para aprender a desarrollar una aplicación Android completa, desde la lógica de juego hasta la preparación para su publicación.

## Objetivos del proyecto

- Desarrollar una aplicación móvil funcional de principio a fin con **Flutter** y **Dart**.
- Aplicar una **arquitectura por capas** que separe datos, lógica de negocio e interfaz.
- Gestionar el estado de una aplicación con varias fases mediante **Riverpod**.
- Estudiar un modelo de **monetización basado en publicidad** integrando **Google AdMob**.
- Completar el proceso de **preparación para publicación** en Android: icono, pantalla de carga y firma de la aplicación.
- Explorar el uso de **asistentes de programación basados en IA** (GitHub Copilot) dentro de un flujo de desarrollo real.

## Funcionalidades

**Configuración de la partida**
- Registro de jugadores (mínimo 3).
- Número de impostores configurable, limitado a la mitad de los jugadores.
- Dos niveles de dificultad: el impostor recibe una palabra falsa relacionada (*fácil*) o ninguna pista (*difícil*).
- Selección de categoría temática o modo aleatorio.

**Contenido**

Banco de aproximadamente 490 parejas de palabras (palabra real / palabra del impostor) organizadas en cinco categorías:

| Categoría | Parejas |
|---|:---:|
| Animales | 100 |
| Comida | 100 |
| Deportes | 100 |
| Videojuegos | 90 |
| Streamers | 100 |

**Desarrollo de la partida**
- Revelación privada del rol a cada jugador por turnos.
- Selección aleatoria del jugador que inicia la ronda de descripciones.
- Sistema de votación con múltiples rondas hasta que se cumple una condición de victoria:
  - Ganan los **tripulantes** si se expulsa a todos los impostores.
  - Gana el **impostor** si el número de impostores iguala al de tripulantes.

## Arquitectura y tecnologías

### Stack

| Componente | Tecnología |
|---|---|
| Framework | Flutter (Dart SDK `^3.10.4`) |
| Gestión de estado | `flutter_riverpod` |
| Interfaz y animaciones | `flutter_animate`, `google_fonts` |
| Publicidad | `google_mobile_ads` (Google AdMob) |
| Utilidades | `uuid`, `equatable`, `url_launcher` |
| Recursos nativos | `flutter_launcher_icons`, `flutter_native_splash` |

### Estructura del código

```
lib/
├── main.dart                  Punto de entrada e inicialización del SDK de anuncios
├── config/
│   ├── router/                Navegación entre pantallas
│   └── theme/                 Tema visual de la aplicación
├── data/
│   └── word_repository.dart   Repositorio del banco de palabras
├── logic/
│   └── game_provider.dart     Estado y reglas del juego
├── models/                    Entidades del dominio (Player, TopicPair)
└── ui/
    ├── common/                Componentes reutilizables y gestión de anuncios
    └── screens/               Pantallas de la aplicación
```

### Modelo de estado

La lógica del juego está centralizada en un `StateNotifier` de Riverpod (`GameNotifier`) que modela la partida como una máquina de estados con las siguientes fases:

```
setup → reveal → voting ⇄ roundResult → end
```

Cada transición se produce mediante un método explícito (`startGame`, `nextTurn`, `voteOut`, `continueGame`, `resetGame`), y el estado es inmutable (`copyWith` + `Equatable`). Así, la interfaz solo refleja el estado y no contiene reglas de juego.

## Monetización

Uno de los objetivos del proyecto era entender cómo se integra la publicidad en una aplicación móvil y cómo afecta a la experiencia de usuario. Se implementaron dos formatos de AdMob:

- **Banner** en la pantalla principal (`lib/ui/common/banner_ad_widget.dart`).
- **Anuncio intersticial** al finalizar la partida (`lib/ui/common/ad_helper.dart`). Para no interrumpir el juego:
  - El anuncio se **precarga** durante la fase de votación.
  - Si no está disponible o falla al mostrarse, la aplicación **continúa sin bloquear** al usuario.

> **Nota:** el código utiliza los identificadores de prueba oficiales de Google, por lo que no genera ingresos reales.

## Instalación y ejecución

**Requisitos:** [Flutter SDK](https://docs.flutter.dev/get-started/install) y un dispositivo o emulador Android.

```bash
git clone https://github.com/dansaan/Impostor_Game.git
cd Impostor_Game
flutter pub get
flutter run
```

Para generar una versión *release* firmada es necesario aportar un keystore propio y el fichero `android/key.properties`. Por motivos de seguridad, ninguno de los dos se incluye en el repositorio.

## Metodología y uso de IA

El desarrollo se realizó con el apoyo de **GitHub Copilot** como asistente de programación. Lo utilicé principalmente para:

- Acelerar la escritura de código repetitivo y de configuración.
- Resolver dudas sobre la API de Flutter y de los paquetes utilizados.
- Proponer soluciones que después revisé, adapté e integré en la arquitectura del proyecto.

El objetivo no era delegar el desarrollo, sino aprender a trabajar con estas herramientas de forma crítica: entender el código generado, validarlo y mantener el control sobre el diseño de la aplicación.

## Resultados de aprendizaje

- Ciclo completo de desarrollo de una aplicación móvil con Flutter.
- Diseño de una arquitectura por capas y separación de responsabilidades.
- Gestión de estado inmutable con Riverpod.
- Integración de un SDK de terceros (Google Mobile Ads) y gestión de sus casos de error.
- Configuración de recursos nativos y firma de aplicaciones Android.
- Uso de asistentes de IA en un proyecto real.

## Limitaciones y trabajo futuro

- La cobertura de pruebas es mínima: solo hay un test de arranque, sin pruebas unitarias de la lógica del juego.
- El contenido está solo en español y almacenado en el código, sin posibilidad de ampliarlo desde la app.
- Posibles mejoras:
  - Categorías personalizadas creadas por los jugadores.
  - Temporizador para las rondas de descripción.
  - Internacionalización.
  - Persistencia de los jugadores entre sesiones.

---

<div align="center">
<sub>Proyecto personal con fines educativos.</sub>
</div>
