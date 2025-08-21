# Contributing to Nix Templates

¡Gracias por tu interés en contribuir a este proyecto! Este documento te guiará a través del proceso de contribución.

## 🚀 Cómo Contribuir

### 1. Fork y Clone

1. Haz un fork del repositorio
2. Clona tu fork localmente:
   ```bash
   git clone https://github.com/msyo19/nix-templates.git
   cd nix-templates
   ```

### 2. Configurar el Entorno de Desarrollo

```bash
# Activar el entorno de desarrollo
nix develop

# Verificar que todo funciona
./scripts/check-flakes.sh
```

### 3. Crear una Rama

```bash
git checkout -b feature/nueva-caracteristica
```

### 4. Hacer Cambios

- Modifica los archivos necesarios
- Asegúrate de que los templates funcionen:
  ```bash
  # Probar un template
  mkdir test-template
  cd test-template
  nix flake init -t ..#python
  nix develop
  cd ..
  rm -rf test-template
  ```

### 5. Verificar Cambios

```bash
# Ejecutar verificaciones locales
./scripts/check-flakes.sh

# Verificar formateo
nixpkgs-fmt --check .
```

### 6. Commit y Push

```bash
git add .
git commit -m "feat: agregar nueva característica"
git push origin feature/nueva-caracteristica
```

### 7. Crear Pull Request

1. Ve a tu fork en GitHub
2. Crea un Pull Request
3. Describe los cambios realizados

## 📋 Guías de Desarrollo

### Estructura de Templates

Cada template debe seguir esta estructura:

```
template-name/
├── flake.nix          # Configuración del template
└── README.md          # Documentación (opcional)
```

### Convenciones de Naming

- **Templates**: Usar nombres descriptivos (`python`, `go`, `nodejs`)
- **Commits**: Usar [Conventional Commits](https://www.conventionalcommits.org/)
- **Branches**: `feature/`, `fix/`, `docs/`, `refactor/`

### Verificaciones Requeridas

Antes de hacer commit, asegúrate de que:

- ✅ Todos los `flake.nix` son válidos
- ✅ Los templates se pueden generar correctamente
- ✅ El código está formateado con `nixpkgs-fmt`
- ✅ No hay errores de sintaxis

## 🐛 Reportar Bugs

Si encuentras un bug:

1. Verifica que no esté ya reportado en [Issues](https://github.com/msyo19/nix-templates/issues)
2. Crea un nuevo issue con:
   - Descripción clara del problema
   - Pasos para reproducir
   - Comportamiento esperado vs actual
   - Información del sistema (OS, versión de Nix)

## 💡 Sugerencias de Mejoras

Para sugerir nuevas características:

1. Crea un issue con la etiqueta `enhancement`
2. Describe la funcionalidad propuesta
3. Explica por qué sería útil
4. Incluye ejemplos de uso si es posible

## 📝 Documentación

Al agregar nuevos templates:

- Actualiza el `README.md` principal
- Incluye ejemplos de uso
- Documenta las herramientas incluidas
- Agrega comandos útiles

## 🤝 Código de Conducta

- Sé respetuoso y inclusivo
- Mantén las discusiones constructivas
- Ayuda a otros contribuidores
- Sigue las mejores prácticas de la comunidad

## 📞 Contacto

Si tienes preguntas o necesitas ayuda:

- Abre un issue en GitHub
- Únete a las discusiones en los Pull Requests
- Revisa la documentación existente

¡Gracias por contribuir! 🎉
