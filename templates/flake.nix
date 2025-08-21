{
  description = "Development shell: Go, Python (uv), Node.js with enhanced terminal.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f system);
    in {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config = { allowUnfree = true; };
          };

          # Plugins Zsh
          zshPlugins = with pkgs; [
            zsh-autosuggestions
            zsh-syntax-highlighting
          ];

          # Python con uv
          pythonEnv = pkgs.python3.withPackages (ps: with ps; [
            pip
            virtualenv
            black
            flake8
            mypy
            uv  # <-- uv como reemplazo moderno de pip
          ]);

          # Herramientas y lenguajes
          myTools = with pkgs; [
                         # Shell y prompt
             zsh
             starship

            # Terminal utilities
            micro
            tmux
            direnv
            bat
            fzf
            zoxide
            eza
            ripgrep

            # DevOps / Sysadmin
            git
            jq
            yq
            httpie
            ansible

            # Lenguajes
            go
            gopls
            delve
            nodejs
            typescript
            eslint
            prettier
            nodePackages.pnpm
            (pkgs.yarn.override { nodejs = pkgs.nodejs; })

            # Python moderno
            pythonEnv
            
            # NerdFonts para iconos
            pkgs.nerd-fonts.jetbrains-mono
            pkgs.nerd-fonts.fira-code
            pkgs.nerd-fonts.hack
          ] ++ zshPlugins;

        in
        pkgs.mkShell {
          buildInputs = myTools;

          shellHook = ''
            # -----------------------------------------------
            # Configurar Starship con tema personalizado
            # -----------------------------------------------
            export STARSHIP_CONFIG="$HOME/.config/starship.toml"
            mkdir -p "$HOME/.config"
            
                        # Crear configuración de Starship completa
            cat > "$STARSHIP_CONFIG" << 'EOF'
# Configuración de Starship para desarrollo completo
format = """
$username\
$hostname\
$git_branch\
$git_status\
$custom\
$status\
$character"""

# Símbolo de usuario
[username]
style_user = "bold green"
format = "[$user]($style_user)@"
disabled = false
show_always = true

[hostname]
style = "cyan"
ssh_only = false
format = "[$hostname]($style) "

# Git
[git_branch]
symbol = "🌿 "
style = "magenta"
format = "[$symbol$branch]($style) "

[git_status]
style = "red"
              format = "([$all_status$ahead_behind]($style) )"
conflicted = "⚡"
ahead = "⇡$${count}"
behind = "⇣$${count}"
diverged = "⇕⇡$${ahead_count}⇣$${behind_count}"
up_to_date = "✓"
untracked = "?"
stashed = "≡"
modified = "!"
staged = "+"
renamed = "»"
deleted = "✘"

# Módulo Go personalizado
[custom.go]
command = "go version 2>/dev/null | cut -d' ' -f3 | sed 's/go//'"
when = "command -v go"
style = "bold blue"
format = "🐹 v$output "

# Módulo Python personalizado
[custom.python]
command = "python --version 2>/dev/null | cut -d' ' -f2"
when = "command -v python"
style = "bold yellow"
format = "🐍 v$output "

# Módulo Node.js personalizado
[custom.nodejs]
command = "node --version 2>/dev/null | sed 's/v//'"
when = "command -v node"
style = "bold green"
format = "🟢 v$output "

# Módulo TypeScript personalizado
[custom.typescript]
command = "tsc --version 2>/dev/null | cut -d' ' -f2"
when = "command -v tsc"
style = "bold blue"
format = "📘 v$output "

# Módulo Rust personalizado
[custom.rust]
command = "rustc --version 2>/dev/null | cut -d' ' -f2"
when = "command -v rustc"
style = "bold red"
format = "🦀 v$output "

# Módulo Package universal
[custom.package]
command = """
if [ -f package.json ]; then
  node -p "require('./package.json').version" 2>/dev/null
elif [ -f pyproject.toml ]; then
  python -c "import tomllib; print(tomllib.load(open('pyproject.toml', 'rb'))['project']['version'])" 2>/dev/null
elif [ -f setup.py ]; then
  python setup.py --version 2>/dev/null
elif [ -f Cargo.toml ]; then
  grep "^version" Cargo.toml | cut -d'"' -f2 2>/dev/null
fi
"""
when = "test -f package.json -o -f pyproject.toml -o -f setup.py -o -f Cargo.toml"
style = "bold magenta"
format = "📦 v$output "



# Estado del último comando
[status]
format = "[$symbol$status]($style) "
style = "red"
disabled = false

# Símbolo principal del prompt
[character]
success_symbol = "[➜](green)"
error_symbol = "[✗](red)"
format = "$symbol "
EOF

            
             
                           # Configurar NerdFonts para iconos
              export FONTCONFIG_PATH="${pkgs.nerd-fonts.jetbrains-mono}/etc/fonts:${pkgs.nerd-fonts.fira-code}/etc/fonts:${pkgs.nerd-fonts.hack}/etc/fonts"
              
              # Configuración adicional para macOS
              if [[ "$OSTYPE" == "darwin"* ]]; then
                export FONTCONFIG_FILE="${pkgs.fontconfig}/etc/fonts/fonts.conf"
                export DYLD_LIBRARY_PATH="${pkgs.fontconfig}/lib:$DYLD_LIBRARY_PATH"
              fi

             # Configurar .zshrc para persistencia
             ZSHRC="$HOME/.zshrc"
             
             # Crear backup del .zshrc original si existe
             if [ -f "$ZSHRC" ] && ! grep -q "# Nix Templates General Dev" "$ZSHRC"; then
               cp "$ZSHRC" "$ZSHRC.backup.$(date +%Y%m%d_%H%M%S)"
             fi
             
             # Agregar configuración al .zshrc si no existe
             if ! grep -q "# Nix Templates General Dev" "$ZSHRC"; then
               cat >> "$ZSHRC" << 'ZSHRC_EOF'

# ========================================
# Nix Templates General Dev Configuration
# ========================================

# Configurar Starship
export STARSHIP_CONFIG="$HOME/.config/starship.toml"

# Inicializar herramientas
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(direnv hook zsh)"

# Plugins Zsh
source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Alias generales
alias ls='eza --icons -lah'
alias cat='bat'
alias v='micro'
alias e='micro'
alias nano='micro'
alias rg='rg --json'

# Configuración específica para Go
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"
export GO111MODULE=on
export GOPROXY=direct

# Configuración específica para Python
export PYTHONPATH="$PWD:$PYTHONPATH"
export PIP_DISABLE_PIP_VERSION_CHECK=1

# Configuración específica para Node.js
export NODE_ENV=development
export NPM_CONFIG_CACHE="$HOME/.npm"
export YARN_CACHE_FOLDER="$HOME/.cache/yarn"
export PNPM_HOME="$HOME/.local/share/pnpm"
export PATH="$PNPM_HOME:$PATH"

ZSHRC_EOF
             fi

             # Detectar el shell y configurar starship y herramientas
             if [ -n "$ZSH_VERSION" ]; then
               # Configuración para Zsh
               eval "$(starship init zsh)"
               eval "$(zoxide init zsh)"
               eval "$(direnv hook zsh)"

               # Plugins
               source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
               source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
             elif [ -n "$BASH_VERSION" ]; then
               # Configuración para Bash
               eval "$(starship init bash)"
               eval "$(zoxide init bash)"
               eval "$(direnv hook bash)"
             fi
             
             # Cambiar a zsh si está disponible y no estamos ya en zsh
             if command -v zsh >/dev/null 2>&1 && [ -z "$ZSH_VERSION" ]; then
               echo -e "\033[33mCambiando a Zsh para mejor experiencia...\033[0m"
               exec zsh
             fi

             # -----------------------------------------------
             # Alias (para la sesión actual)
             # -----------------------------------------------
             alias ls='eza --icons -lah'
             alias cat='bat'
             alias v='micro'
             alias e='micro'
             alias nano='micro'
             alias rg='rg --json'

            # Mensaje de bienvenida
            echo -e "\n\033[32m¡Bienvenido a tu entorno de desarrollo completo con Nix! 🚀\033[0m"
            echo -e "Herramientas listas: Go, Python (uv), Node.js, Git, Ansible y más."
            echo -e "Terminal mejorada: starship con tema personalizado, zoxide, direnv activados.\n"
            echo -e "\033[34mComandos útiles:\033[0m"
            echo -e "  go version      - Verificar Go"
            echo -e "  python --version - Verificar Python"
            echo -e "  node --version  - Verificar Node.js"
            echo -e "  z <dir>         - Navegación rápida con zoxide\n"
          '';
        });
    };
}
