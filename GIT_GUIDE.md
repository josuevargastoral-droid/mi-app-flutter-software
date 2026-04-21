# Guía de Git para el Proyecto

## Configuración Inicial del Repositorio

### Paso 1: Inicializar Git (Primera vez)
```bash
cd miapp
git init
git config user.name "Tu Nombre"
git config user.email "tu.email@example.com"
```

### Paso 2: Agregar Archivos
```bash
git add .
```

### Paso 3: Primer Commit
```bash
git commit -m "feat: Crear estructura base de la aplicación Flutter B21"
```

### Paso 4: Crear Rama Principal
```bash
git branch -M main
```

### Paso 5: Agregar Repositorio Remoto (en GitHub/GitLab)
```bash
git remote add origin https://github.com/tuusuario/miapp.git
git push -u origin main
```

## Flujo de Trabajo para el Grupo

### Para el Scrum Master
1. Crear repositorio privado o público
2. Hacer push inicial con la estructura base
3. Invitar integrantes del grupo como colaboradores

### Para Cada Integrante
1. Clonar el repositorio
   ```bash
   git clone https://github.com/grupo/miapp.git
   cd miapp
   ```

2. Crear rama de trabajo personal
   ```bash
   git branch nombre-integrante
   git checkout nombre-integrante
   ```
   O en una línea:
   ```bash
   git checkout -b nombre-integrante
   ```

3. Realizar cambios y commits
   ```bash
   git add .
   git commit -m "feat: Agregar funcionalidad XYZ"
   ```

4. Push a su rama
   ```bash
   git push origin nombre-integrante
   ```

5. Crear Pull Request en GitHub
   - Ir a la rama
   - Hacer clic en "Compare & Pull Request"
   - Agregar descripción
   - Esperar review del Scrum Master

6. Merge a main
   - El Scrum Master revisa y aprueba
   - Se hace merge a la rama main

## Convenciones de Commits

### Formato
```
<tipo>: <descripción corta>

<descripción detallada (opcional)>

<pie de página (opcional)>
```

### Tipos Comunes
- **feat**: Nueva característica
- **fix**: Corrección de bug
- **docs**: Cambios en documentación
- **style**: Cambios en formato (sin lógica)
- **refactor**: Refactorización de código
- **test**: Agregar o actualizar tests
- **chore**: Cambios en build, dependencias

### Ejemplos
```bash
# Nueva pantalla
git commit -m "feat: Agregar pantalla de búsqueda de personas"

# Bug fix
git commit -m "fix: Corregir crash al cargar dirección sin teléfono"

# Actualizar docs
git commit -m "docs: Actualizar README con instrucciones de API"

# Refactorización
git commit -m "refactor: Reorganizar servicios de datos"
```

## Ramas Recomendadas

```
main (o master)
├── feature/busqueda-personas
├── feature/exportar-pdf
├── feature/autenticacion
└── bugfix/crash-direccion
```

## Comandos Útiles

### Ver estado actual
```bash
git status
```

### Ver historial de commits
```bash
git log --oneline
```

### Ver diferencias
```bash
git diff
git diff nombrearchivo.dart
```

### Deshacer cambios
```bash
# Descartar cambios no commiteados
git checkout -- nombrearchivo.dart

# Deshacer último commit (mantener cambios)
git reset --soft HEAD~1

# Deshacer completamente
git reset --hard HEAD~1
```

### Mergear ramas
```bash
git checkout main
git merge nombre-integrante
```

### Eliminar rama local
```bash
git branch -d nombre-rama
```

### Eliminar rama remota
```bash
git push origin --delete nombre-rama
```

## Resolución de Conflictos

Si hay conflictos al hacer merge:
1. Git marcará los conflictos con `<<<<<<<`, `=======`, `>>>>>>>`
2. Editar manualmente los archivos
3. Elegir qué cambios mantener
4. Hacer commit del merge
   ```bash
   git add .
   git commit -m "merge: Resolver conflictos de main"
   ```

## .gitignore
El archivo `.gitignore` ya está configurado para:
- Archivos generados por Flutter
- Directorios de dependencias
- Archivos de IDE
- Archivos temporales

## Flujo Recomendado Paso a Paso

```
1. Crear rama personal
   git checkout -b feature/mi-funcionalidad

2. Hacer cambios

3. Verificar cambios
   git status

4. Agregar cambios
   git add .

5. Commit
   git commit -m "feat: Descripción de cambios"

6. Push
   git push origin feature/mi-funcionalidad

7. Pull Request en GitHub

8. Review y aprobación

9. Merge a main

10. Actualizar local
    git checkout main
    git pull origin main
```

## Integración Continua (Opcional)

### GitHub Actions
Crear archivo `.github/workflows/flutter-ci.yml`:
```yaml
name: Flutter CI

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter format --set-exit-if-changed .
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk
```

## Recursos Útiles
- [Git Documentation](https://git-scm.com/doc)
- [GitHub Guides](https://guides.github.com/)
- [Conventional Commits](https://www.conventionalcommits.org/)
- [Oh Shit, Git!?!](https://ohshitgit.com/)

---
**Última actualización**: 21 de abril de 2026
