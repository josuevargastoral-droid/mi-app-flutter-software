# Mi Primera Aplicación Móvil - Flutter

Aplicación móvil que visualiza información de 5 tablas: Sexo, Persona, Dirección, Teléfono y Estado Civil.

## Características

- ✅ Visualización de tabla Sexo
- ✅ Visualización de tabla Persona
- ✅ Visualización de tabla Dirección
- ✅ Visualización de tabla Teléfono
- ✅ Visualización de tabla Estado Civil
- ✅ Interfaz Material Design 3
- ✅ Datos simulados para demostración

## Instalación

### Requisitos Previos

- Flutter SDK 3.0.0 o superior
- Dart SDK 3.0.0 o superior

### Pasos

```bash
# 1. Clonar el repositorio
git clone <url-del-repositorio>
cd miapp

# 2. Instalar dependencias
flutter pub get

# 3. Ejecutar la aplicación
flutter run
```

## Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada
├── models/                   # Modelos de datos
│   ├── sexo.dart
│   ├── persona.dart
│   ├── direccion.dart
│   ├── telefono.dart
│   ├── estado_civil.dart
│   └── index.dart
├── screens/                  # Pantallas de la aplicación
│   ├── home_screen.dart
│   ├── sexo_screen.dart
│   ├── persona_screen.dart
│   ├── direccion_screen.dart
│   ├── telefono_screen.dart
│   ├── estado_civil_screen.dart
│   └── index.dart
├── services/                 # Servicios de datos
│   └── data_service.dart
└── widgets/                  # Componentes reutilizables
    ├── info_card.dart
    ├── data_table_widget.dart
    └── index.dart
```

## Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo móvil
- **Dart**: Lenguaje de programación
- **Material Design 3**: Diseño de interfaz

## Próximas Mejoras

- Conectar a API real
- Agregar búsqueda y filtros
- Implementar CRUD completo
- Persistencia local con SQLite
- Dark mode

## Licencia

Este proyecto es parte de una actividad académica.

---

**Versión**: 1.0.0
**Flutter**: 3.41.7# Mi Primera Aplicación Móvil con Flutter

## Descripción

Aplicación móvil desarrollada en Flutter como parte de la Actividad B21 del programa de Tecnologías de la Información (2S 2025).

La aplicación permite visualizar información de múltiples tablas:

- **Sexo**: Géneros disponibles
- **Persona**: Información de personas (nombre, apellido, cédula, email, fecha nacimiento)
- **Dirección**: Direcciones asociadas a personas
- **Teléfono**: Números telefónicos de contacto
- **Estado Civil**: Estados civiles disponibles

## Requisitos Previos

- Flutter SDK 3.0.0 o superior
- Dart SDK 3.0.0 o superior
- Android SDK / Xcode (según el dispositivo objetivo)
- Visual Studio Code o Android Studio

## Instalación

### 1. Clonar el repositorio

```bash
git clone <url-del-repositorio>
cd miapp
```

### 2. Descargar dependencias

```bash
flutter pub get
```

### 3. Ejecutar la aplicación

#### En emulador Android

```bash
flutter run
```

#### En dispositivo físico

Conectar el dispositivo y ejecutar:

```bash
flutter run
```

#### Para iOS (en macOS)

```bash
flutter run -d ios
```

## Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada de la aplicación
├── models/                   # Modelos de datos
│   ├── sexo.dart
│   ├── persona.dart
│   ├── direccion.dart
│   ├── telefono.dart
│   ├── estado_civil.dart
│   └── index.dart
├── screens/                  # Pantallas de la aplicación
│   ├── home_screen.dart
│   ├── sexo_screen.dart
│   ├── persona_screen.dart
│   ├── direccion_screen.dart
│   ├── telefono_screen.dart
│   ├── estado_civil_screen.dart
│   └── index.dart
├── services/                 # Servicios (API, datos)
│   └── data_service.dart
└── widgets/                  # Widgets reutilizables
    ├── data_table_widget.dart
    ├── info_card.dart
    └── index.dart
```

## Características Principales

### 1. Pantalla de Inicio (Home)

- Interfaz intuitiva con navegación a todas las tablas
- Diseño responsivo con gradientes
- Información de la aplicación

### 2. Visualización de Tablas

- Cada tabla tiene su propia pantalla
- Información presentada en tarjetas (cards)
- Indicadores visuales con colores y iconos únicos

### 3. Datos Mock

- Datos de ejemplo precargados
- Fácil transición a API real
- Simulación de llamadas asincrónicas

### 4. Diseño Responsive

- Soporte para múltiples tamaños de pantalla
- Layouts adaptables
- Scroll horizontal para tablas grandes

## Datos de Ejemplo

### Tabla Sexo

- Masculino
- Femenino
- Otro

### Tabla Persona

- Juan Pérez
- María García
- Carlos López

### Tabla Dirección

- Esmeraldas
- Quito
- Guayaquil

### Tabla Teléfono

- Números de celular y fijo
- Identificación de números principales
- Asociación con personas

### Tabla Estado Civil

- Soltero
- Casado
- Divorciado
- Viudo
- Unión Libre

## Cómo Extender la Aplicación

### Integración con API

Actualizar `DataService` en `lib/services/data_service.dart`:

```dart
import 'package:http/http.dart' as http;

static Future<List<Persona>> getPersonas() async {
  final response = await http.get(Uri.parse('https://tu-api.com/personas'));
  if (response.statusCode == 200) {
    List jsonResponse = json.decode(response.body);
    return jsonResponse.map((data) => Persona.fromJson(data)).toList();
  }
  throw Exception('Error cargando personas');
}
```

### Agregar Nuevas Tablas

1. Crear modelo en `lib/models/nueva_tabla.dart`
2. Crear pantalla en `lib/screens/nueva_tabla_screen.dart`
3. Agregar método en `DataService`
4. Agregar botón en `HomeScreen`

### Persistencia Local

Considerar agregar:

- SQLite con paquete `sqflite`
- Hive para almacenamiento local
- Shared preferences para datos simples

## Compilación para Producción

### Android

```bash
flutter build apk
flutter build appbundle  # Para Google Play
```

### iOS

```bash
flutter build ios
```

## Troubleshooting

### Error: "Flutter SDK not found"

```bash
flutter config --android-studio-path=/path/to/android/studio
```

### Problema con dependencias

```bash
flutter clean
flutter pub get
flutter pub upgrade
```

### Emulador no inicia

```bash
flutter emulators
flutter emulators launch <emulator_id>
```

## Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo
- **Dart**: Lenguaje de programación
- **Material Design 3**: Diseño de interfaz

## Período Académico

- **Período**: 2S 2025
- **Carrera**: Tecnologías de la Información
- **Nivel**: Sexto Semestre
- **Actividad**: B21 - Mi primera aplicación móvil con Flutter
- **Sede**: Esmeraldas
- **Universidad**: [Tu Universidad]

## Licencia

[Especifica la licencia - ej: MIT, GPL, etc.]

## Autores

- Nombre del Scrum Master (Creador del repositorio inicial)
- [Nombres de integrantes del grupo]

## Contacto

Para preguntas o reportar problemas, crear un issue en el repositorio.

---

**Última actualización**: 21 de abril de 2026
