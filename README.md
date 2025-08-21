# 🚀 Nix Templates - Entornos de Desarrollo Modernos y Reproducibles

Una colección de **templates de Nix** optimizados para crear entornos de desarrollo con configuraciones avanzadas de terminal, prompts personalizados y herramientas modernas.

## 📋 Índice

- [✨ Características Principales](#-características-principales)
- [🎯 Uso Rápido](#-uso-rápido)
- [📁 Templates Disponibles](#-templates-disponibles)
  - [🐍 Python Template](#-python-template-python)
  - [🟢 Go Template](#-go-template-go)
  - [🟦 Node.js Template](#-nodejs-template-nodejs)
  - [🥟 Bun Template](#-bun-template-bun)
  - [🚀 Dev Shell Template](#-dev-shell-template-dev-shell)
- [🌟 Experiencia de Terminal Mejorada](#-experiencia-de-terminal-mejorada)
  - [🎨 Prompt Personalizado con Starship](#-prompt-personalizado-con-starship)
  - [🚀 Herramientas de Navegación](#-herramientas-de-navegación)
  - [⚡ Auto-configuración](#-auto-configuración)
- [🛠️ Instalación](#️-instalación)
  - [Prerrequisitos](#prerrequisitos)
  - [Instalar Nix](#instalar-nix-si-no-lo-tienes)
  - [Opción Recomendada: Instalación Oficial](#-opción-recomendada-instalación-oficial)
  - [Opción Automatizada: Script Incluido](#-opción-automatizada-script-incluido)
  - [Verificar instalación](#-verificar-instalación)
  - [Documentación Oficial](#-documentación-oficial)
- [🎯 Ejemplos de Uso](#-ejemplos-de-uso)
- [📁 Estructura del Repositorio](#-estructura-del-repositorio)
- [🔧 Desarrollo Local](#-desarrollo-local)
- [🤝 Contribuir](#-contribuir)
- [❓ FAQ](#-faq)
- [📝 Licencia](#-licencia)
- [🙏 Agradecimientos](#-agradecimientos)

## ✨ Características Principales

### 🎨 Terminal Avanzada con Starship
- **Prompt personalizado** con temas específicos por lenguaje
- **Detección automática de shell** (Bash/Zsh)
- **Auto-switch a Zsh** para mejor experiencia
- **Configuración automática** de starship, zoxide, direnv

### 🔧 Herramientas Modernas Incluidas
- **Starship** - Prompt ultra-rápido y personalizable
- **Zoxide** - Navegación inteligente de directorios (`z <dir>`)
- **Eza** - Alternativa moderna a `ls` con iconos
- **Bat** - Visor de archivos con resaltado de sintaxis
- **Ripgrep** - Búsqueda ultra-rápida en archivos
- **Micro** - Editor de texto moderno
- **Fzf** - Búsqueda difusa interactiva

## 🎯 Uso Rápido

### Usar Templates desde GitHub

```bash
# Template para Python
nix flake init -t github:msyo19/nix-templates#python

# Template para Go
nix flake init -t github:msyo19/nix-templates#go

# Template para Node.js
nix flake init -t github:msyo19/nix-templates#nodejs

# Template para Bun
nix flake init -t github:msyo19/nix-templates#bun

# Template completo con todos los lenguajes
nix flake init -t github:msyo19/nix-templates#dev-shell
```

### Activar el entorno de desarrollo

```bash
# Después de inicializar el template
nix develop
# ✅ Auto-cambio a Zsh (si está disponible)
# ✅ Starship activado automáticamente
# ✅ Tema personalizado aplicado
# ✅ Todas las herramientas disponibles
```

## 📁 Templates Disponibles

### 🐍 Python Template (`#python`)
**Entorno especializado para desarrollo en Python con herramientas modernas**

**Herramientas incluidas:**
- Python 3 + `uv` (gestor moderno de paquetes)
- `black`, `ruff`, `mypy`, `pytest` (formateo, linting, testing)
- `bandit` (análisis de seguridad)
- `pip-tools`, `pipx` (gestión de dependencias)

**Tema de Starship:**
- 🐍 Ícono de Python con versión
- 📦 Información de paquete/proyecto
- 🎨 Colores: Python en amarillo, directorio en cian

**Alias útiles:**
```bash
format     # black + isort
lint       # ruff check
typecheck  # mypy
test       # pytest
test-cov   # pytest con cobertura
```

### 🟢 Go Template (`#go`)
**Entorno especializado para desarrollo en Go con tooling completo**

**Herramientas incluidas:**
- Go + `gopls` (language server)
- `delve` (debugger)
- `golangci-lint` (linting avanzado)
- `air` (hot reload)

**Tema de Starship:**
- 🐹 Ícono de Go con versión
- 🔧 Información de módulo
- 🎨 Colores: Go en cian, git en púrpura

**Alias útiles:**
```bash
gb         # go build
gr         # go run
gt         # go test
air        # hot reload
golint     # golangci-lint run
```

### 🟦 Node.js Template (`#nodejs`)
**Entorno especializado para desarrollo en Node.js/TypeScript**

**Herramientas incluidas:**
- Node.js + TypeScript
- `npm`, `yarn`, `pnpm`, `bun` (múltiples gestores)
- ESLint + Prettier (linting y formateo)
- Herramientas de testing y desarrollo

**Tema de Starship:**
- 🟢 Ícono de Node.js con versión
- 📘 TypeScript con versión
- 📦 Información de package.json
- 🎨 Colores: Node en verde, TypeScript en azul

**Alias útiles:**
```bash
ni         # npm install
nr         # npm run
nt         # npm test
lint       # eslint
format     # prettier
```

### 🥟 Bun Template (`#bun`)
**Entorno moderno con Bun runtime ultra-rápido**

**Herramientas incluidas:**
- Bun runtime completo
- TypeScript nativo
- Vitest para testing
- ESLint + Prettier

**Tema de Starship:**
- 🥟 Ícono de Bun con versión
- 🟢 Node.js (compatibilidad)
- 📘 TypeScript
- 🎨 Colores: Bun en amarillo, TypeScript en azul

**Alias útiles:**
```bash
br         # bun run
bt         # bun test
vitest     # bun test (vitest)
```

### 🚀 Dev Shell Template (`#dev-shell`)
**Entorno completo con todos los lenguajes y herramientas**

**Incluye:**
- **Todos los lenguajes:** Go, Python, Node.js
- **Herramientas DevOps:** Git, Ansible, Docker tools
- **Terminal completa:** Todas las herramientas modernas
- **Configuración universal:** Funciona con cualquier proyecto

**Tema de Starship:**
- 🎯 Detección automática de lenguaje activo
- 🔄 Soporte para múltiples lenguajes simultáneos
- 🎨 Colores dinámicos según contexto

## 🌟 Experiencia de Terminal Mejorada

### 🎨 Prompt Personalizado con Starship

Cada template incluye un tema de Starship optimizado:

```
[usuario] on [hostname] in [ruta] on [rama] [✓] 🐍 v3.11.0 📦 v1.0.0 ➜
```

**Elementos del prompt:**
- 👤 **Usuario** (azul) y **hostname** (verde)
- 📁 **Directorio actual** (cian, truncado inteligentemente)
- 🌿 **Rama de Git** (púrpura) con **estado** (iconos coloridos)
- 🔧 **Lenguaje/Runtime** con **versión** (colores específicos)
- 📦 **Información de proyecto/paquete** (rojo)
- ⏱️ **Duración de comandos** (>2s, amarillo)
- ✅/❌ **Estado del último comando** (verde/rojo)

### 🚀 Herramientas de Navegación

**Zoxide - Navegación inteligente:**
```bash
z docs        # Salta a cualquier directorio que contenga "docs"
z -           # Volver al directorio anterior
zi            # Interfaz interactiva de selección
```

**Eza - Listado moderno:**
```bash
ls            # Lista con iconos, colores y metadata
l             # Lista detallada
la            # Incluye archivos ocultos
```

**Fzf - Búsqueda difusa:**
```bash
**<TAB>       # Completado difuso para archivos/directorios
CTRL+R        # Búsqueda en historial de comandos
CTRL+T        # Búsqueda de archivos
```

### ⚡ Auto-configuración

Al ejecutar `nix develop`:

1. **Detección automática** de shell (Bash/Zsh)
2. **Configuración de Starship** con tema personalizado
3. **Auto-switch a Zsh** si está disponible
4. **Activación de herramientas**: zoxide, direnv, plugins
5. **Mensaje de bienvenida** con información del entorno

## 🛠️ Instalación

### Prerrequisitos
- Linux, macOS, o WSL en Windows
- Nix con soporte para flakes

> **💡 Recomendación:** Para una instalación más controlada y comprensión del proceso, recomendamos seguir la [documentación oficial de Nix](https://nixos.org/download/) y activar los flakes manualmente. Sin embargo, también incluimos un script automatizado para facilitar el proceso.

### Instalar Nix (si no lo tienes)

Hay dos formas de instalar Nix. **Recomendamos usar la documentación oficial** y activar los flakes manualmente, pero también incluimos un script automatizado.

#### 🎯 **Opción Recomendada: Instalación Oficial**

**Linux (Multi-usuario - Recomendado):**
```bash
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon
```

**macOS (Multi-usuario - Recomendado):**
```bash
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install)
```

**Windows (WSL2 con systemd):**
```bash
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon
```

**Activar flakes manualmente:**
```bash
# Crear directorio de configuración
sudo mkdir -p /etc/nix

# Habilitar flakes y nuevo CLI
echo "extra-experimental-features = nix-command flakes" | sudo tee -a /etc/nix/nix.conf

# Recargar configuración
sudo systemctl restart nix-daemon
```

#### ⚡ **Opción Automatizada: Script Incluido**

Nuestro script automatiza la instalación y configuración de flakes:

```bash
chmod +x instal_nix.sh
./instal_nix.sh
```

**¿Qué hace el script?**
- ✅ Detecta automáticamente tu sistema operativo
- ✅ Instala Nix con la configuración óptima
- ✅ Habilita flakes automáticamente
- ✅ Configura el entorno para desarrollo

#### 🔍 **Verificar instalación:**
```bash
nix --version
nix flake --version
```

#### 📚 **Documentación Oficial**

Para más información sobre la instalación de Nix:
- **📖 [Documentación oficial de Nix](https://nixos.org/download/)** - Guía completa de instalación
- **🔧 [Manual de Nix](https://nixos.org/manual/nix/stable/installation/installing-binary.html)** - Instrucciones detalladas
- **🚀 [Script de instalación incluido](https://raw.githubusercontent.com/msyo19/nix-templates/refs/heads/main/instal_nix.sh)** - Nuestro script automatizado

## 🎯 Ejemplos de Uso

### Proyecto Python con uv

```bash
mkdir mi-proyecto-python && cd mi-proyecto-python
nix flake init -t github:msyo19/nix-templates#python
nix develop  # 🚀 Terminal mejorada activada

# Inicializar proyecto con uv
uv init
uv add fastapi uvicorn
uv run python main.py
```

### Proyecto Go con hot reload

```bash
mkdir mi-api-go && cd mi-api-go
nix flake init -t github:msyo19/nix-templates#go
nix develop  # 🚀 Entorno Go completo

# Inicializar módulo Go
go mod init mi-api
air  # Hot reload automático
```

### Proyecto Node.js con TypeScript

```bash
mkdir mi-app-node && cd mi-app-node
nix flake init -t github:msyo19/nix-templates#nodejs
nix develop  # 🚀 Node.js + TypeScript listo

# Configurar proyecto
npm init -y
npm install -D typescript @types/node
npx tsc --init
```

### Proyecto Bun ultra-rápido

```bash
mkdir mi-app-bun && cd mi-app-bun
nix flake init -t github:msyo19/nix-templates#bun
nix develop  # 🚀 Bun runtime activado

# Inicializar con Bun
bun init
bun install
bun run dev
```

## 📁 Estructura del Repositorio

```
nix-templates/
├── flake.nix                 # 🏗️  Flake principal con templates
├── flake.lock               # 🔒 Lock file de dependencias
│
├── python-dev/              # 🐍 Template Python
│   └── flake.nix           # Configuración Python + Starship
├── go-dev/                  # 🟢 Template Go  
│   └── flake.nix           # Configuración Go + Starship
├── nodejs-dev/              # 🟦 Template Node.js
│   └── flake.nix           # Configuración Node.js + Starship
├── bun-dev/                 # 🥟 Template Bun
│   └── flake.nix           # Configuración Bun + Starship
├── templates/               # 🚀 Template completo
│   └── flake.nix           # Configuración universal
│
├── scripts/                 # 🔧 Scripts de desarrollo
│   └── check-flakes.sh     # Verificación de flakes
├── instal_nix.sh           # 📦 Instalador de Nix
├── CHANGELOG.md            # 📝 Historial de cambios
├── CONTRIBUTING.md         # 🤝 Guía de contribución
└── README.md               # 📖 Este archivo
```

## 🔧 Desarrollo Local

### Probar templates localmente

```bash
# Clonar el repositorio
git clone https://github.com/msyo19/nix-templates.git
cd nix-templates

# Probar templates
nix flake init -t .#python    # Template Python
nix flake init -t .#go        # Template Go
nix flake init -t .#nodejs    # Template Node.js
nix flake init -t .#bun       # Template Bun
nix flake init -t .#dev-shell # Template completo
```

### Verificar flakes

```bash
# Verificar todos los flakes
nix flake check

# Verificar flake específico
nix flake check ./go-dev
nix flake check ./python-dev
```

### Desarrollo del repositorio

```bash
# Activar entorno de desarrollo
nix develop

# Verificar cambios
./scripts/check-flakes.sh
```

## 🤝 Contribuir

1. **Fork** el repositorio
2. **Crea** una rama para tu feature (`git checkout -b feature/nueva-caracteristica`)
3. **Prueba** tus cambios (`nix flake check`)
4. **Commit** tus cambios (`git commit -am 'Agregar nueva característica'`)
5. **Push** a la rama (`git push origin feature/nueva-caracteristica`)
6. **Crea** un Pull Request

### 📋 Guidelines

- Mantén consistencia en configuraciones de Starship
- Agrega alias útiles para cada lenguaje
- Documenta nuevas herramientas
- Prueba en múltiples sistemas

## ❓ FAQ

**P: ¿Puedo usar estos templates sin Nix?**
R: No, están diseñados específicamente para Nix. Pero puedes extraer las configuraciones de Starship.

**P: ¿Funcionan en Windows?**
R: Sí, a través de WSL con NixOS o cualquier distribución Linux.

**P: ¿Puedo personalizar los temas de Starship?**
R: Sí, cada template crea `~/.config/starship.toml` que puedes modificar.

**P: ¿Cómo actualizo las herramientas?**
R: `nix flake update` en el directorio del proyecto.

## 📝 Licencia

Este proyecto está bajo la **Licencia MIT**. Ver el archivo [`LICENSE`](LICENSE) para más detalles.

## 🙏 Agradecimientos

- [**NixOS**](https://nixos.org/) - Sistema de gestión de paquetes reproducible
- [**Documentación oficial de Nix**](https://nixos.org/download/) - Guía de instalación y configuración
- [**Starship**](https://starship.rs/) - Prompt moderno ultra-rápido
- [**Zoxide**](https://github.com/ajeetdsouza/zoxide) - Navegación inteligente
- [**Eza**](https://github.com/eza-community/eza) - Listado moderno de archivos
- **Comunidad de Nix** - Por el ecosistema increíble

---

**⭐ Si te resulta útil, no olvides darle una estrella al repositorio!**

---

**[⬆️ Volver al índice](#-índice)**