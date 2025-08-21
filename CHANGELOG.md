# Changelog

Todos los cambios notables en este proyecto serán documentados en este archivo.

El formato está basado en [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
y este proyecto adhiere a [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- GitHub Actions para CI/CD automático
- Script de verificación local de flakes
- Documentación completa de templates
- Pre-commit hooks para calidad de código

### Changed
- Reorganización de estructura de templates
- Mejora en documentación y ejemplos
- Actualización de dependencias de Nix

### Fixed
- Corrección de paquetes obsoletos (exa → eza)
- Simplificación de dependencias de Python
- Validación mejorada de templates

## [1.0.0] - 2024-01-XX

### Added
- Template para Python con uv, black, ruff, mypy
- Template para Go con gopls, delve
- Template para Node.js con TypeScript, ESLint, Prettier
- Template para Bun con TypeScript
- Template completo (dev-shell) con todos los lenguajes
- Entornos de desarrollo con terminal mejorada (starship, zsh)
- Herramientas de desarrollo modernas (micro, bat, fzf, etc.)

### Features
- Soporte para múltiples sistemas (Linux, macOS)
- Configuración automática de herramientas de desarrollo
- Alias útiles para cada lenguaje
- Integración con herramientas de terminal modernas

---

## Tipos de Cambios

- **Added**: Nueva funcionalidad
- **Changed**: Cambios en funcionalidad existente
- **Deprecated**: Funcionalidad que será removida
- **Removed**: Funcionalidad removida
- **Fixed**: Corrección de bugs
- **Security**: Correcciones de seguridad
