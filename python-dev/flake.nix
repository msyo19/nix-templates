{
  description = "Development shell: Python with uv and enhanced terminal.";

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

          # Python con herramientas de desarrollo
          pythonEnv = pkgs.python3.withPackages (ps: with ps; [
            pip
            virtualenv
            black
            flake8
            mypy
            pytest
            pytest-cov
            pytest-asyncio
            ipython
            jupyter
            notebook
          ]);

          # Herramientas específicas para Python
          pythonTools = with pkgs; [
            # Gestores de paquetes
            uv
            poetry
            
            # Herramientas de desarrollo
            ruff  # Linter y formatter rápido
            isort  # Organizador de imports
            
            # Herramientas adicionales
            pre-commit  # Git hooks
            bandit  # Security linter
            pip-tools  # Herramientas para pip
            pipx  # Instalar herramientas Python globalmente
          ];

                     # Herramientas de terminal y desarrollo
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

                           # NerdFonts para iconos
              pkgs.nerd-fonts.jetbrains-mono
              pkgs.nerd-fonts.fira-code
              pkgs.nerd-fonts.hack

             # Python y herramientas
             pythonEnv
             pythonTools
           ] ++ zshPlugins;

        in
        pkgs.mkShell {
          buildInputs = myTools;

          shellHook = ''
            # -----------------------------------------------
            # Configuración específica para Python
            # -----------------------------------------------
            export PYTHONPATH="$PWD:$PYTHONPATH"
            export PIP_DISABLE_PIP_VERSION_CHECK=1
            
            # Configurar uv
            export UV_CACHE_DIR="$HOME/.cache/uv"
            export UV_CONFIG_DIR="$HOME/.config/uv"
            
            # -----------------------------------------------
            # Configurar Starship con tema personalizado
            # -----------------------------------------------
            export STARSHIP_CONFIG="$HOME/.config/starship.toml"
            mkdir -p "$HOME/.config"
            
            # Crear configuración de Starship para Python
            cat > "$STARSHIP_CONFIG" << 'EOF'
 # Configuración de Starship para desarrollo Python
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

# Módulo Python personalizado
[custom.python]
command = "python --version 2>/dev/null | cut -d' ' -f2"
when = "command -v python"
style = "bold yellow"
format = "🐍 v$output "

# Módulo Virtual Environment
[custom.venv]
command = "basename \"$VIRTUAL_ENV\" 2>/dev/null || echo ''"
when = "test -n \"$VIRTUAL_ENV\""
style = "bold blue"
format = "🔵 $output "

# Módulo uv/pip
[custom.uv]
command = "uv --version 2>/dev/null | cut -d' ' -f2"
when = "command -v uv"
style = "bold purple"
format = "⚡ uv$output "

# Módulo Package (setup.py/pyproject.toml)
[custom.package]
command = "python -c \"import tomllib; print(tomllib.load(open('pyproject.toml', 'rb'))['project']['version'])\" 2>/dev/null || python setup.py --version 2>/dev/null"
when = "test -f pyproject.toml -o -f setup.py"
style = "bold red"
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
             if [ -f "$ZSHRC" ] && ! grep -q "# Nix Templates Python Dev" "$ZSHRC"; then
               cp "$ZSHRC" "$ZSHRC.backup.$(date +%Y%m%d_%H%M%S)"
             fi
             
             # Agregar configuración al .zshrc si no existe
             if ! grep -q "# Nix Templates Python Dev" "$ZSHRC"; then
               cat >> "$ZSHRC" << 'ZSHRC_EOF'

# ========================================
# Nix Templates Python Dev Configuration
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

# Alias para Python
alias py='python'
alias py3='python3'
alias pip='uv pip'
alias pip3='uv pip'
alias venv='uv venv'
alias uv='uv'

# Alias para herramientas Python
alias black='black'
alias ruff='ruff'
alias mypy='mypy'
alias pytest='pytest'
alias pt='pytest'
alias ptv='pytest -v'
alias ptc='pytest --cov'
alias isort='isort'

# Alias para desarrollo
alias format='black . && isort .'
alias lint='ruff check .'
alias typecheck='mypy .'
alias test='pytest'
alias test-cov='pytest --cov --cov-report=html'

# Configuración específica para Python
export PYTHONPATH="$PWD:$PYTHONPATH"
export PIP_DISABLE_PIP_VERSION_CHECK=1
export UV_CACHE_DIR="$HOME/.cache/uv"
export UV_CONFIG_DIR="$HOME/.config/uv"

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
             # Alias específicos para Python (para la sesión actual)
             # -----------------------------------------------
             alias ls='eza --icons -lah'
             alias cat='bat'
             alias v='micro'
             alias e='micro'
             alias nano='micro'
             alias rg='rg --json'
             
             # Alias para Python (para la sesión actual)
             alias py='python'
             alias py3='python3'
             alias pip='uv pip'
             alias pip3='uv pip'
             alias venv='uv venv'
             alias uv='uv'
             
             # Alias para herramientas Python (para la sesión actual)
             alias black='black'
             alias ruff='ruff'
             alias mypy='mypy'
             alias pytest='pytest'
             alias pt='pytest'
             alias ptv='pytest -v'
             alias ptc='pytest --cov'
             alias isort='isort'
             
             # Alias para desarrollo (para la sesión actual)
             alias format='black . && isort .'
             alias lint='ruff check .'
             alias typecheck='mypy .'
             alias test='pytest'
             alias test-cov='pytest --cov --cov-report=html'

            # Mensaje de bienvenida
            echo -e "\n\033[32m¡Bienvenido a tu entorno de desarrollo Python con Nix! 🐍\033[0m"
            echo -e "Herramientas Python listas: uv, black, ruff, mypy, pytest y más."
            echo -e "Terminal mejorada: starship con tema personalizado, zoxide, direnv activados.\n"
            echo -e "\033[34mComandos útiles:\033[0m"
            echo -e "  uv init        - Inicializar proyecto con uv"
            echo -e "  uv add <pkg>   - Agregar dependencia"
            echo -e "  uv run <cmd>   - Ejecutar comando en entorno virtual"
            echo -e "  format         - Formatear código (black + isort)"
            echo -e "  lint           - Linting con ruff"
            echo -e "  typecheck      - Type checking con mypy"
            echo -e "  test           - Ejecutar tests\n"
          '';
        });
    };
}
