# Textos para la página de itch.io — Recaudador del Bosque

Copia cada bloque en el campo que se indica de **Dashboard → Create new project**.

---

## Campos básicos

| Campo | Valor |
|---|---|
| **Title** | Recaudador del Bosque |
| **Project URL** | `recaudador-del-bosque` |
| **Short description or tagline** | Cobra impuestos a los animales del reino… si puedes resolver sus acertijos. |
| **Classification** | Games |
| **Kind of project** | HTML (y luego sube también el APK y marca "Android") |
| **Release status** | Prototype |
| **Pricing** | No payments (o "$0 or donate" si quieren donaciones) |
| **Genre** | Puzzle (secundario: Adventure) |
| **Tags** | `3D`, `puzzle`, `educational`, `low-poly`, `godot`, `animals`, `spanish`, `riddles`, `exploration`, `mobile` |
| **AI generation disclosure** | Sí: se usó IA (Claude) como apoyo de programación. El arte y los textos del juego no son generados por IA. |
| **Custom noun** | (vacío) |
| **Platforms** (por archivo) | Web (navegador) · Android (APK) |
| **Languages** | Spanish |
| **Inputs** | Keyboard, Mouse, Xbox controller, Touchscreen |
| **Accessibility** | Configurable controls (ajustes de controles táctiles) |

### Embed options (para el build web)

- **Viewport dimensions:** 1280 × 720
- ✅ Mobile friendly · orientación **Landscape**
- ✅ Automatically start on page load: **no** (deja el botón "Run game")
- ✅ Fullscreen button
- ❌ SharedArrayBuffer support: **no hace falta** (exportamos sin hilos)
- Frame options: ✅ Click to launch in fullscreen (en celular)

---

## Description (pégala en el editor; usa los títulos como Heading)

**Cobra impuestos a los animales del reino… si puedes resolver sus acertijos.**

Eres el nuevo recaudador del rey. Recorre 8 biomas, del Bosque Susurrante a la Cumbre del Rey, y cóbrale a cada animal. Ninguno paga a la primera: todos te retan con un acertijo. Si aciertas a la primera cobras el impuesto completo; si fallas, pagan menos… o nada.

Y cuidado con los lobos. A mitad del camino te cortan el paso con una pregunta de cultura general. Si te equivocas, te roban parte de lo que llevas. Usa tus ganancias para comprar protección: un silbato, un perro guardián o una escolta armada.

### Características

- 8 niveles con dificultad creciente: más animales, acertijos más difíciles y lobos más ladrones.
- 16 animales con su propio impuesto y su propio acertijo.
- Bellotas doradas escondidas y monedas de bonus en plataformas.
- Movimiento con game feel: doble salto, dash, coyote time, input buffering y screenshake.
- Se juega con teclado y ratón, gamepad o pantalla táctil (joystick virtual y botones ajustables).
- Tutorial interactivo, menú de pausa y 3 ranuras de guardado.
- Cada partida se registra en una base de datos con leaderboard y un dashboard web.

### Controles

| Acción | Teclado y ratón | Gamepad | Táctil |
|---|---|---|---|
| Moverse | WASD / flechas | Stick izquierdo | Joystick (pulgar izquierdo) |
| Cámara | Ratón | Stick derecho | Arrastrar a la derecha |
| Correr | Shift | LB | Joystick a fondo |
| Saltar (doble salto) | Espacio | A | SALTAR |
| Dash | Q | B | DASH |
| Hablar / cobrar | E | X | HABLAR |
| Pausa | P | Start | Botón II |
| Saltar tutorial | Tab | Back | Botón en pantalla |

Si juegas en el navegador, haz clic en el juego para que tome el ratón. **Esc** lo libera.

### Notas de la versión web

- La versión web no se conecta a la base de datos ni al leaderboard: el servidor del proyecto corre en una PC local (HTTP) y el navegador no permite conectarse a él desde itch.io (HTTPS). El juego funciona completo; los eventos simplemente no se envían.
- El progreso y los ajustes sí se guardan en tu navegador.
- La primera carga descarga unos 150 MB; las siguientes son más rápidas.
- Para la experiencia completa con base de datos descarga el **APK** para Android o el proyecto desde GitHub.

---

## Proceso de desarrollo

### Concepto inicial

La idea surgió de una pregunta: ¿cómo hacer un juego que enseñe sin sentirse como tarea? En lugar de poner un examen después de jugar, los acertijos son la mecánica central. Cobrar impuestos le da un objetivo claro y algo de humor, y el lobo que te roba agrega tensión. Público objetivo: estudiantes de 10 a 18 años y jugadores casuales, jugando en el celular o en la compu.

### Diseño

**Core loop:** explorar el bosque → encontrar un animal → resolver su acertijo → cobrar → sobrevivir al lobo → comprar protección → siguiente nivel.

Decisiones clave:

- Equivocarse cuesta dinero, no te saca del juego. Así el jugador sigue intentando en lugar de frustrarse.
- Segundo intento con pago reducido: premia saber la respuesta, pero da otra oportunidad.
- La dificultad sube por nivel con cuatro perillas: número de animales, nivel de los acertijos, cuánto paga el segundo intento y cuánto roba el lobo.
- Niveles generados por código a partir de una tabla de datos, para poder ajustar la dificultad sin rehacer escenas.

### Herramientas

- **Godot 4.7** y GDScript (juego).
- **Python, FastAPI y SQLite** (servidor, base de datos, leaderboard y dashboard web).
- **Quaternius**: Stylized Nature MegaKit y Ultimate Animated Animals (modelos 3D, CC0).
- Audio sintetizado por código dentro del juego (sin archivos de sonido).
- **Git y GitHub** para trabajar en equipo.
- **IA (Claude)** como apoyo de programación y depuración.

### Etapas

1. **Prototipo:** movimiento en tercera persona, animales y el primer sistema de acertijos.
2. **Tutorial y menú:** tutorial paso a paso con un Shiba instructor y un menú principal con escena 3D de fondo.
3. **Persistencia y datos:** guardado en 3 ranuras, base de datos con cada acción del jugador, leaderboard y dashboard web (dificultad por nivel, mapas de recorrido, audiencia).
4. **Niveles:** 8 biomas con dificultad creciente y nombres de animales que coinciden con sus modelos.
5. **Game feel:** coyote time, input buffering, screenshake por trauma y feedback visual y sonoro.
6. **Móvil:** controles táctiles con multitouch, ajustes de controles, vibración y exportación a Android.
7. **Publicación:** build web y página en itch.io.

### Retos técnicos

- **El juego se cerraba en Android tras jugar un rato.** Leímos el registro del celular (logcat) y vimos que fallaba en el hilo de audio: la música en bucle leía unas muestras más allá del final del sonido. En PC no pasaba nada; Android cerraba la app. Lo resolvimos agregando un margen al final de cada sonido.
- **La cámara se metía bajo el piso.** Cambiamos la cámara a un brazo con colisión (SpringArm3D) que la acerca al jugador cuando algo la tapa.
- **Moverse y saltar a la vez en pantalla táctil.** Cada dedo se sigue por su índice, y los botones disparan las mismas acciones que el teclado, así el buffer y el coyote time funcionan igual.
- **Guardar sin internet.** Los eventos se guardan en una cola local y se reenvían cuando el servidor vuelve, sin duplicarse.
- **Teclado en los acertijos.** Después de fallar una opción, el foco se perdía; ahora pasa a la primera opción disponible.

### Playtesting

Registramos cada partida en la base de datos:

- 7 partidas, 41 minutos de juego y 76 acertijos respondidos, con 61 % de acierto.
- El Desierto Ardiente fue el nivel con más abandono: 11 intentos y solo 2 terminados.

Con esos datos revisamos la dificultad del Desierto, encontramos el cierre en Android y ajustamos la intensidad del screenshake, que al principio casi no se notaba.

### Lo que aprendimos y qué mejoraríamos

- Medir cómo juega la gente cambia las decisiones: los datos mostraron problemas que no veíamos jugando nosotros.
- Probar en el dispositivo real desde el inicio. El error de Android solo apareció en el celular.
- En una siguiente versión: más acertijos diseñados junto con docentes, idioma inglés, personajes propios y leaderboard en línea.

---

## Créditos

**Equipo 4TNature**

- **Luis Alonso España Gómez:** programación base y prototipo, diseño de juego (movimiento, animales y acertijos).
- **Eduardo Alfonso Mata Cruz:** programación y sistemas (base de datos, leaderboard y dashboard web), game feel, niveles y versión móvil.
- **Juan Ramón Ochoa Ochoa:** concepto original del juego, QA y playtesting.

**Recursos de terceros**

- Stylized Nature MegaKit, por Quaternius. Licencia CC0. https://quaternius.com
- Ultimate Animated Animals, por Quaternius. Licencia CC0. https://quaternius.com
- Motor Godot Engine 4.7. Licencia MIT. https://godotengine.org
- Música y efectos de sonido generados por código por el equipo.

*Proyecto desarrollado en la clase de Diseño de Videojuegos, impartida por el Dr. José Luis David Bonilla Carranza, Centro Universitario de Ciencias Exactas e Ingenierías (CUCEI), Universidad de Guadalajara, 2026.*

Código fuente: https://github.com/404lalo/recaudador-del-bosque
