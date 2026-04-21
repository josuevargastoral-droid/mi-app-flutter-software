# 📋 Instrucciones para el Scrum Master - Actividad B21

## 🚀 PASO 1: Subir el Repositorio a GitHub/GitLab

El repositorio local ya está inicializado. Ahora el **Scrum Master** debe crear un repositorio remoto.

### Opción A: GitHub (Recomendado)

1. **Crear repositorio en GitHub**
   - Ir a https://github.com/new
   - Nombre: `miapp` (o el nombre que prefieras)
   - Descripción: "Aplicación Flutter B21 - Visualización de tablas"
   - Privado o Público: Según necesidades del grupo
   - NO marcar "Initialize with README"
   - Crear repositorio

2. **Conectar el repositorio local al remoto**
   ```bash
   cd "c:\Users\Usuario\OneDrive\Documentos\6TO A TIC\SOFTWARE\miapp"
   git remote add origin https://github.com/tusuario/miapp.git
   git branch -M main
   git push -u origin main
   ```
   > Reemplaza `tusuario` con tu usuario de GitHub

3. **Verificar**
   ```bash
   git remote -v
   ```

### Opción B: GitLab

1. Crear repositorio en https://gitlab.com/projects/new
2. Ejecutar los mismos comandos que GitHub, pero con la URL de GitLab

## 👥 PASO 2: Compartir el Repositorio con el Equipo

### En GitHub
1. Ir a `Settings` → `Collaborators`
2. Buscar y agregar a cada integrante del grupo
3. Enviar invitación

### En GitLab
1. Ir a `Project Settings` → `Members`
2. Agregar a los integrantes como "Developers"

## 📝 PASO 3: Instrucciones para los Integrantes del Grupo

Compartir estas instrucciones con cada integrante:

### Clonar el Repositorio
```bash
git clone https://github.com/tusuario/miapp.git
cd miapp
flutter pub get
```

### Crear Rama Personal
```bash
git checkout -b nombre-integrante
```
Reemplaza `nombre-integrante` con tu nombre (ej: `git checkout -b juan-perez`)

### Realizar Cambios
Los integrantes pueden:
- Mejorar la interfaz
- Agregar búsqueda/filtros
- Conectar una API
- Optimizar código

### Hacer Commit y Push
```bash
git add .
git commit -m "feat: Descripción de cambios"
git push origin nombre-integrante
```

### Crear Pull Request
1. Ir al repositorio en GitHub/GitLab
2. Hacer clic en "Compare & pull request"
3. Esperar review del Scrum Master
4. Merge a main

## ✅ PASO 4: Verificación Final

Antes de entregar, el Scrum Master debe verificar:

- [ ] El repositorio está en GitHub/GitLab
- [ ] Todos los archivos están presentes
- [ ] El commit inicial existe
- [ ] Los integrantes pueden clonar el repo
- [ ] La app compila sin errores (`flutter pub get` y `flutter run`)
- [ ] Todas las tablas se visualizan correctamente

## 📊 Estado de Implementación

### ✅ Implementado por el Scrum Master
- [x] Estructura base de la aplicación
- [x] Tabla SEXO funcionando
- [x] Documentación completa
- [x] Repositorio Git inicializado

### ⏳ Para los Integrantes (Opcional)
La aplicación ya incluye:
- [x] Tabla PERSONA
- [x] Tabla DIRECCIÓN
- [x] Tabla TELÉFONO
- [x] Tabla ESTADO CIVIL

**Nota**: Todas las tablas ya están implementadas. Los integrantes pueden:
1. Hacer cambios cosméticos
2. Agregar nuevas funcionalidades
3. Mejorar la experiencia del usuario
4. Conectar a una API real

## 🔗 Enlaces Útiles

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Guides](https://guides.github.com/)
- [Flutter Documentation](https://flutter.dev/docs)
- Ver `GIT_GUIDE.md` para más detalles

## ❓ Preguntas Frecuentes

**P: ¿Qué pasa si nadie hace cambios?**
R: Está bien. La aplicación ya está completa y funcional. El objetivo es que aprendan a colaborar en Git.

**P: ¿Cómo actualizar la rama main después de merges?**
```bash
git checkout main
git pull origin main
```

**P: ¿Cómo eliminar una rama local?**
```bash
git branch -d nombre-rama
```

---
**Estado**: ✅ Repositorio listo para compartir
**Fecha**: 21 de abril de 2026
