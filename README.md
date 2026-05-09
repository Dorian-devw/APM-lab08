# APM — Laboratorio 08 · Flutter multiplataforma

Aplicación de demostración en **Flutter** para el curso de desarrollo multiplataforma. El laboratorio pone el foco en **navegación entre pantallas** (`Navigator`), **estructura de vistas** (`Scaffold`, listas, formularios prototipo) y un **tema visual tipo wireframe** (estilo mockup / Balsamiq) usando **Material 3**.

---

## Tabla de contenidos

1. [Objetivos del laboratorio](#objetivos-del-laboratorio)
2. [Qué incluye la aplicación](#qué-incluye-la-aplicación)
3. [Flujo de navegación](#flujo-de-navegación)
4. [Estructura del proyecto](#estructura-del-proyecto)
5. [Requisitos previos](#requisitos-previos)
6. [Instalación y ejecución](#instalación-y-ejecución)
7. [Dependencias](#dependencias)
8. [Detalle técnico por pantalla](#detalle-técnico-por-pantalla)
9. [Tema wireframe](#tema-wireframe)
10. [Notas para el repositorio](#notas-para-el-repositorio)

---

## Objetivos del laboratorio

- Implementar **varias vistas** enlazadas con el sistema de rutas imperativo de Flutter.
- Usar **`Navigator.push`** para avanzar a nuevas pantallas y apilarlas en el historial.
- Usar **`Navigator.pushAndRemoveUntil`** en el cierre de sesión para **reiniciar el flujo** y volver al login sin poder regresar al menú con “atrás”.
- Construir una **lista de datos estáticos** con `ListView.builder`.
- Montar un **formulario prototipo** (campos + botón informativo) **sin persistencia** en base de datos.
- Aplicar un **tema global** (`ThemeData`) para mantener coherencia visual en toda la app.

---

## Qué incluye la aplicación

| # | Pantalla | Descripción breve |
|---|----------|-------------------|
| 1 | **Login** | Campos de usuario y contraseña; botón que navega al menú (sin validación real de credenciales). |
| 2 | **Menú** | Lista de accesos a registrar producto, listado, perfil y cerrar sesión. |
| 3 | **Registrar producto** | Cinco campos de texto y botón “Guardar” que solo muestra un mensaje de demostración (`SnackBar`). |
| 4 | **Listado de productos** | Lista con productos definidos en código; solo visualización. |
| 5 | **Perfil** | Muestra nombre, apellidos y fecha de nacimiento indicados en el enunciado del lab. |
| 6 | **Logout** | Confirmación; al aceptar, limpia la pila de rutas y vuelve al login. |

---

## Flujo de navegación

```
Login ──push──► Menú ──push──► [ Registrar | Listado | Perfil | Logout ]
                                  │           │         │        │
                                  │           │         │        └── pushAndRemoveUntil ──► Login
                                  │           │         └── pop (flecha atrás)
                                  │           └── pop
                                  └── pop
```

- **Entre login y menú, y desde el menú hacia el resto:** se usa `Navigator.push` con `MaterialPageRoute`.
- **Cerrar sesión (confirmación):** `Navigator.pushAndRemoveUntil` hasta `LoginScreen` con predicado `(route) => false`, de modo que **no queden rutas anteriores** en la pila.

---

## Estructura del proyecto

```
lib/
├── main.dart                 # Punto de entrada; MaterialApp y tema wireframe
├── theme/
│   └── wireframe_theme.dart  # ThemeData, colores, paneles y filas del menú
└── screens/
    ├── login_screen.dart
    ├── menu_screen.dart
    ├── register_product_screen.dart
    ├── product_list_screen.dart
    ├── profile_screen.dart
    └── logout_screen.dart
```

---

## Requisitos previos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado y en el `PATH`.
- Editor recomendado: VS Code o Android Studio con plugins de Flutter/Dart.
- Dispositivo físico, emulador Android o simulador iOS (o `flutter run -d windows` / `chrome` según tu entorno).

Comprobar instalación:

```bash
flutter doctor
```

---

## Instalación y ejecución

1. **Clonar el repositorio** (sustituye la URL por la de tu fork o clase):

   ```bash
   git clone https://github.com/TU_USUARIO/apm-lab08.git
   cd apm-lab08
   ```

2. **Obtener dependencias:**

   ```bash
   flutter pub get
   ```

3. **Ejecutar la app:**

   ```bash
   flutter run
   ```

   Opcional: listar dispositivos y elegir uno:

   ```bash
   flutter devices
   flutter run -d <id_dispositivo>
   ```

4. **Análisis estático** (recomendado antes de entregar):

   ```bash
   flutter analyze
   ```

### Nota sobre `google_fonts`

La primera vez que ejecutes la app, puede ser necesaria **conexión a Internet** para descargar la fuente **Patrick Hand**; después Flutter suele cachearla en el dispositivo o en el directorio de desarrollo.

---

## Dependencias

| Paquete | Uso en el laboratorio |
|---------|------------------------|
| `flutter` (SDK) | Framework UI y motor Dart. |
| `cupertino_icons` | Iconografía adicional (plantilla Flutter). |
| `google_fonts` | Tipografía manuscrita para el aspecto wireframe. |

Versión de Dart declarada en `pubspec.yaml`: **SDK ^3.11.4** (ajusta si tu entorno de clase usa otra versión acordada).

---

## Detalle técnico por pantalla

### 1. Login (`login_screen.dart`)

- `Scaffold` + `AppBar` con `bottom: wireframeAppBarBottom()` para la línea inferior del encabezado.
- Formulario envuelto en `WireframePanel` (caja con borde grueso).
- Navegación: `Navigator.push` → `MenuScreen`.

### 2. Menú (`menu_screen.dart`)

- Lista vertical de `WireframeMenuRow`: cada fila es un `Material` + `InkWell` con borde, icono, título y subtítulo.
- Cada fila llama a `Navigator.push` hacia la pantalla correspondiente.

### 3. Registrar producto (`register_product_screen.dart`)

- Cinco `TextField`: nombre, código, precio, stock, descripción.
- Botón `OutlinedButton` que muestra `SnackBar` con texto del tipo *solo demostración*; **no guarda** datos.

### 4. Listado de productos (`product_list_screen.dart`)

- Lista estática en una constante (`List<Map<String, String>>`).
- `ListView.builder` + `Card` + `ListTile` por ítem.
- Mini placeholder dibujado con `CustomPaint` y `CustomPainter` (borde + diagonales).

### 5. Perfil (`profile_screen.dart`)

- Datos mostrados en paneles: nombre **Frank**, apellido **Sinca Orozco**, fecha **22 de septiembre del 2002**.

### 6. Logout (`logout_screen.dart`)

- Mensaje de confirmación y botones “Salir” / “Cancelar”.
- Salir: `Navigator.pushAndRemoveUntil` hasta `LoginScreen`.

---

## Tema wireframe

El archivo `lib/theme/wireframe_theme.dart` concentra:

- **`buildWireframeTheme()`** — construye el `ThemeData` (Material 3, colores tipo lienzo/mockup, bordes gruesos).
- **`WireframeColors`** — paleta reutilizable.
- **`WireframePanel`** — contenedor con borde para agrupar contenido.
- **`WireframeMenuRow`** — fila del menú con feedback al toque.
- **`wireframeAppBarBottom()`** — `PreferredSize` para la raya bajo el `AppBar`.

---

## Notas para el repositorio

- Este proyecto es **académico / prototipo**: no implementa autenticación real ni almacenamiento persistente.
- Si subes el repo a GitHub, conviene añadir en **About** una descripción corta y, si aplica, la licencia que indique tu institución o “solo uso educativo”.
- Para capturas: ejecuta la app y documenta cada pantalla en la wiki o en la descripción del release, si tu curso lo pide.

---

## Autor y contexto

Proyecto elaborado para **Laboratorio 08** del curso de **aplicaciones multiplataforma (Dart/Flutter)**.  
Nombre en perfil de la app: **Frank Sinca Orozco**.

Si este README es un fork para entrega, personaliza la URL del `git clone` y los datos de autor según las indicaciones de tu docente.
