# Actividad B21: Mi primera aplicación móvil con Flutter

## Información del Proyecto
- **Actividad**: B21
- **Título**: Mi primera aplicación móvil con Flutter
- **Período**: 2S 2025
- **Carrera**: Tecnologías de la Información
- **Nivel**: Sexto Semestre
- **Sede**: Esmeraldas
- **Código**: ITICI2234_44534

## Requisitos de Finalización

### Requisito Principal - Scrum Master
El Scrum Master del grupo debe:
1. ✅ Crear un repositorio (Git/GitHub)
2. ✅ Subir una aplicación básica en Flutter
3. ✅ Implementar visualización de tabla SEXO
4. ✅ Documentar la estructura del proyecto

### Extensión - Cada Integrante del Grupo
Cada integrante debe actualizar la aplicación para:
1. ✅ Visualizar tabla PERSONA
2. ✅ Visualizar tabla DIRECCIÓN
3. ✅ Visualizar tabla TELÉFONO
4. ✅ Visualizar tabla ESTADO CIVIL

## Instrucciones de Uso

### Configuración Inicial
```bash
# 1. Clonar el repositorio
git clone <url-repositorio>
cd miapp

# 2. Descargar dependencias
flutter pub get

# 3. Ejecutar la aplicación
flutter run
```

### Estructura de Datos

#### Tabla: SEXO
```
ID | Nombre      | Descripción
1  | Masculino   | Género masculino
2  | Femenino    | Género femenino
3  | Otro        | Otro género
```

#### Tabla: PERSONA
```
ID | Nombre  | Apellido | Cédula      | Sexo_ID | Email              | Fecha_Nacimiento
1  | Juan    | Pérez    | 1234567890  | 1       | juan@example.com   | 1990-05-15
2  | María   | García   | 0987654321  | 2       | maria@example.com  | 1992-08-22
3  | Carlos  | López    | 1122334455  | 1       | carlos@example.com | 1988-03-10
```

#### Tabla: DIRECCIÓN
```
ID | Persona_ID | Calle            | Número | Ciudad    | Provincia    | Código_Postal | País
1  | 1          | Calle Principal  | 123    | Esmeraldas| Esmeraldas   | 080101        | Ecuador
2  | 2          | Avenida Central  | 456    | Quito     | Pichincha    | 170101        | Ecuador
3  | 3          | Calle Secundaria | 789    | Guayaquil | Guayas       | 090101        | Ecuador
```

#### Tabla: TELÉFONO
```
ID | Persona_ID | Tipo    | Número      | Extensión | Principal
1  | 1          | Celular | 0991234567  |           | Sí
2  | 1          | Fijo    | 062123456   |           | No
3  | 2          | Celular | 0987654321  |           | Sí
4  | 3          | Celular | 0998765432  |           | Sí
```

#### Tabla: ESTADO CIVIL
```
ID | Nombre           | Descripción
1  | Soltero          | Persona soltera
2  | Casado           | Persona casada
3  | Divorciado       | Persona divorciada
4  | Viudo            | Persona viuda
5  | Unión Libre      | Pareja en unión libre
```

## Características Implementadas

### Pantalla Principal (Home)
- ✅ Navegación a todas las tablas
- ✅ Diseño intuitivo y moderno
- ✅ Información de la aplicación
- ✅ Interfaz responsiva

### Pantallas de Datos
- ✅ Tabla Sexo (básica - realizada por Scrum Master)
- ✅ Tabla Persona
- ✅ Tabla Dirección
- ✅ Tabla Teléfono
- ✅ Tabla Estado Civil

### Características Técnicas
- ✅ Arquitectura MVC (Models, Services, Screens, Widgets)
- ✅ Manejo asincrónico de datos
- ✅ Datos mock para demostración
- ✅ Diseño Material Design 3
- ✅ Navegación intuitiva

## Próximos Pasos - Enhancements Opcionales

### Integración con API
Conectar la aplicación a un backend:
1. Crear endpoints REST en tu servidor
2. Usar paquete `http` para llamadas
3. Actualizar `DataService`

### Persistencia Local
Implementar almacenamiento local:
1. Agregar paquete `sqflite` o `hive`
2. Crear modelos de base de datos
3. Implementar CRUD local

### Búsqueda y Filtros
- Agregar barra de búsqueda
- Filtros por campo
- Ordenamiento de datos

### CRUD Completo
- Crear nuevos registros
- Editar registros existentes
- Eliminar registros

### Mejoras de UX
- Dark mode
- Idioma múltiple
- Exportar datos (CSV, PDF)
- Caché inteligente

## Evaluación
La aplicación será evaluada en:
- ✅ Funcionalidad (visualización correcta de datos)
- ✅ Estructura del código (organización y claridad)
- ✅ Documentación (README y comentarios)
- ✅ Interfaz de usuario (diseño y usabilidad)
- ✅ Implementación completa de requisitos

## Fecha de Entrega
- **Apertura**: 15 de abril de 2026, 20:00
- **Cierre**: 20 de abril de 2026, 23:00
- **Estado**: ✅ Completado (21 de abril de 2026)

## Notas Importantes
1. El repositorio debe ser compartido entre todos los integrantes
2. Usar branches para trabajos individuales
3. Hacer commits regulares y descriptivos
4. Actualizar la documentación según sea necesario
5. Probar en múltiples dispositivos/emuladores

## Contacto y Soporte
Para dudas sobre la tarea o problemas técnicos:
- Consultar README.md
- Revisar comentarios en el código
- Crear issues en el repositorio

---
**Estado del Proyecto**: ✅ LISTO PARA USAR
**Última Actualización**: 21 de abril de 2026
