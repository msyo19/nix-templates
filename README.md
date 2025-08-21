# 🚀 Nix Templates - Entornos de Desarrollo Reproducibles

Un conjunto de **templates de Nix** para crear entornos de desarrollo especializados con diferentes lenguajes de programación y herramientas modernas.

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
```

## 📁 Templates Disponibles

### 🐍 Python Template (`#python`)
Entorno especializado para desarrollo en **Python** con:
- Python 3 con uv (gestor moderno de paquetes)
- black, flake8, mypy (formateo, linting, type checking)
- Terminal mejorada con starship y zsh plugins
- Herramientas de desarrollo modernas

### 🟢 Go Template (`#go`)
Entorno especializado para desarrollo en **Go** con:
- Go con gopls (language server)
- delve (debugger)
- Terminal mejorada con starship y zsh plugins
- Herramientas de desarrollo y Git

### 🟦 Node.js Template (`#nodejs`)
Entorno especializado para desarrollo en **Node.js** con:
- Node.js con TypeScript
- ESLint, Prettier (linting y formateo)
- pnpm, yarn (gestores de paquetes)
- Terminal mejorada con starship y zsh plugins

### 🥟 Bun Template (`#bun`)
Entorno especializado para desarrollo con **Bun**:
- Bun runtime ultra-rápido
- TypeScript nativo
- Test runner integrado
- Bundler integrado
- Terminal mejorada

### 🚀 Dev Shell Template (`#dev-shell`)
Entorno completo con **todos los lenguajes**:
- Go, Python, Node.js, Bun
- Todas las herramientas de desarrollo
- Terminal completamente potenciada
- Herramientas DevOps (Git, Ansible, etc.)

## ✨ Características Comunes

### 🎨 Terminal Mejorada (en todos los templates)
- **Zsh** con Oh My Zsh
- **Starship** - Prompt moderno y rápido
- **Plugins Zsh**:
  - Autosugerencias
  - Resaltado de sintaxis
- **Herramientas de terminal**:
  - `exa` - Alternativa moderna a `ls`
  - `bat` - Alternativa moderna a `cat`
  - `micro` - Editor de texto moderno
  - `fzf` - Búsqueda difusa
  - `zoxide` - Navegación inteligente de directorios
  - `ripgrep` - Búsqueda rápida en archivos
  - `tmux` - Multiplexor de terminal
  - `direnv` - Variables de entorno automáticas

### 🛠️ Herramientas de Desarrollo
- **Git** - Control de versiones
- **jq, yq** - Procesamiento de JSON/YAML
- **httpie** - Cliente HTTP moderno

## 🚀 Instalación

### Prerrequisitos
- Linux o macOS
- Nix instalado

### Instalar Nix (si no lo tienes)

1. **Usa el script proporcionado:**
   ```bash
   chmod +x instal_nix.sh
   ./instal_nix.sh
   ```

2. **Cierra y vuelve a abrir tu terminal** o ejecuta:
   ```bash
   source /etc/profile
   ```

3. **Verifica la instalación:**
   ```bash
   nix --version
   nix flake --version
   ```

## 🎯 Ejemplos de Uso

### Crear un proyecto Python

```bash
# Crear un nuevo directorio para tu proyecto
mkdir mi-proyecto-python
cd mi-proyecto-python

# Inicializar con el template de Python
nix flake init -t github:msyo19/nix-templates#python

# Activar el entorno
nix develop

# Ahora tienes Python, uv, black, flake8, mypy disponibles
python --version
uv --version
```

### Crear un proyecto Go

```bash
# Crear un nuevo directorio para tu proyecto
mkdir mi-proyecto-go
cd mi-proyecto-go

# Inicializar con el template de Go
nix flake init -t github:msyo19/nix-templates#go

# Activar el entorno
nix develop

# Inicializar un módulo Go
go mod init mi-proyecto
```

### Crear un proyecto Node.js

```bash
# Crear un nuevo directorio para tu proyecto
mkdir mi-proyecto-node
cd mi-proyecto-node

# Inicializar con el template de Node.js
nix flake init -t github:msyo19/nix-templates#nodejs

# Activar el entorno
nix develop

# Inicializar un proyecto Node.js
npm init -y
```

## 📁 Estructura del Repositorio

```
MyTemplates-nix/
├── flake.nix                 # Flake raíz con templates
├── python-dev/              # Template para Python
│   ├── flake.nix
│   └── README.md
├── go-dev/                  # Template para Go
│   ├── flake.nix
│   └── README.md
├── nodejs-dev/              # Template para Node.js
│   ├── flake.nix
│   └── README.md
├── bun-dev/                 # Template para Bun
│   ├── flake.nix
│   └── README.md
├── templates/               # Template completo (dev-shell)
│   └── flake.nix
├── .github/                 # GitHub Actions
│   ├── workflows/
│   │   ├── check-flakes.yml # Verificación de flakes
│   │   ├── nix-format.yml   # Formateo y validación
│   │   └── pr-review.yml    # Revisión de PRs
│   └── dependabot.yml       # Actualizaciones automáticas
├── scripts/                 # Scripts de desarrollo
│   └── check-flakes.sh      # Verificación local
├── .pre-commit-config.yaml  # Pre-commit hooks
├── instal_nix.sh           # Script de instalación de Nix
├── create-project.sh       # Script para crear proyectos
├── download-file.sh        # Script de utilidad
└── README.md               # Este archivo
```

## 🚀 GitHub Actions

Este repositorio incluye GitHub Actions automatizados que se ejecutan en cada push y pull request:

### ✅ Check Nix Flakes
- Verifica que todos los `flake.nix` sean válidos
- Prueba la generación de templates
- Valida la estructura del repositorio
- Muestra información de los templates disponibles

### 🎨 Format and Validate Nix
- Verifica el formateo con `nixpkgs-fmt`
- Valida la sintaxis de todos los archivos `.nix`
- Detecta problemas comunes en archivos Nix

### 🔍 PR Review
- Proporciona comentarios automáticos en pull requests
- Lista los archivos Nix modificados
- Incluye checklist de verificación
- Ofrece recursos y ejemplos de testing

## 🔧 Desarrollo

### Probar templates localmente

```bash
# Probar el template de Python
nix flake init -t .#python

# Probar el template de Go
nix flake init -t .#go

# Probar el template de Node.js
nix flake init -t .#nodejs

# Probar el template de Bun
nix flake init -t .#bun

# Probar el template completo
nix flake init -t .#dev-shell
```

### Activar el shell de desarrollo del repositorio

```bash
nix develop
```

### Verificar todos los flakes

```bash
# Ejecutar el script de verificación local
./scripts/check-flakes.sh

# O verificar manualmente
nix flake check
```

### Configurar pre-commit hooks

```bash
# Instalar pre-commit
pip install pre-commit

# Instalar los hooks
pre-commit install

# Ejecutar manualmente
pre-commit run --all-files
```

## 🤝 Contribuir

1. Fork el repositorio
2. Crea una rama para tu feature (`git checkout -b feature/nueva-caracteristica`)
3. Commit tus cambios (`git commit -am 'Agregar nueva característica'`)
4. Push a la rama (`git push origin feature/nueva-caracteristica`)
5. Crea un Pull Request

## 📝 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 🙏 Agradecimientos

- [NixOS](https://nixos.org/) por el sistema de gestión de paquetes
- [Starship](https://starship.rs/) por el prompt moderno
- [Oh My Zsh](https://ohmyz.sh/) por la configuración de Zsh
- Todos los mantenedores de las herramientas incluidas
