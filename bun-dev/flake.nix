{
  description = "Development shell: Bun with enhanced terminal.";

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
        in {
          default = pkgs.mkShell {
            buildInputs = with pkgs; [
              bun
              typescript
              eslint
              prettier
                             zsh
               starship
              micro
              tmux
              direnv
              bat
              fzf
              zoxide
              eza
              ripgrep
              git
              jq
              yq
              httpie
              zsh-autosuggestions
              zsh-syntax-highlighting
            ];

          shellHook = ''
            # -----------------------------------------------
            # Configuración específica para Bun
            # -----------------------------------------------
            export BUN_INSTALL="$HOME/.bun"
            export PATH="$BUN_INSTALL/bin:$PATH"
            export BUN_ENV=development
            
            # Configurar TypeScript para Bun
            export TS_NODE_PROJECT="tsconfig.json"
            
            # -----------------------------------------------
            # Configurar Starship con tema personalizado
            # -----------------------------------------------
            export STARSHIP_CONFIG="$HOME/.config/starship.toml"
            mkdir -p "$HOME/.config"
            
            # Crear configuración de Starship para Bun
            cat > "$STARSHIP_CONFIG" << 'EOF'
# Configuración de Starship para desarrollo Bun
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

# Módulo Bun personalizado
[custom.bun]
command = "bun --version 2>/dev/null"
when = "command -v bun"
style = "bold yellow"
format = "🥟 v$output "

# Módulo TypeScript personalizado
[custom.typescript]
command = "tsc --version 2>/dev/null | cut -d' ' -f2"
when = "command -v tsc"
style = "bold blue"
format = "📘 v$output "

# Módulo Package.json
[custom.package]
command = "node -p \"require('./package.json').version\" 2>/dev/null"
when = "test -f package.json"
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
             if [ -f "$ZSHRC" ] && ! grep -q "# Nix Templates Bun Dev" "$ZSHRC"; then
               cp "$ZSHRC" "$ZSHRC.backup.$(date +%Y%m%d_%H%M%S)"
             fi
             
             # Agregar configuración al .zshrc si no existe
             if ! grep -q "# Nix Templates Bun Dev" "$ZSHRC"; then
               cat >> "$ZSHRC" << 'ZSHRC_EOF'

# ========================================
# Nix Templates Bun Dev Configuration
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

# Alias para Bun
alias bun='bun'
alias b='bun'

# Alias para desarrollo con Bun
alias dev='bun run dev'
alias start='bun run start'
alias build='bun run build'
alias test='bun test'
alias lint='bun run lint'
alias format='bun run format'
alias typecheck='bun run typecheck'

# Alias para TypeScript
alias ts='bun run ts'
alias tsc='tsc'

# Alias para herramientas
alias ncu='npx npm-check-updates'
alias http='http-server'
alias live='live-server'
alias json='json-server'

# Alias para testing
alias vitest='bun test'
alias vit='bun test'

# Configuración específica para Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export BUN_ENV=development
export TS_NODE_PROJECT="tsconfig.json"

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
             # Alias específicos para Bun (para la sesión actual)
             # -----------------------------------------------
             alias ls='eza --icons -lah'
             alias cat='bat'
             alias v='micro'
             alias e='micro'
             alias nano='micro'
             alias rg='rg --json'
             
             # Alias para Bun (para la sesión actual)
             alias bun='bun'
             alias b='bun'
             
             # Alias para desarrollo con Bun (para la sesión actual)
             alias dev='bun run dev'
             alias start='bun run start'
             alias build='bun run build'
             alias test='bun test'
             alias lint='bun run lint'
             alias format='bun run format'
             alias typecheck='bun run typecheck'
             
             # Alias para TypeScript (para la sesión actual)
             alias ts='bun run ts'
             alias tsc='tsc'
             
             # Alias para herramientas (para la sesión actual)
             alias ncu='npx npm-check-updates'
             alias http='http-server'
             alias live='live-server'
             alias json='json-server'
             
             # Alias para testing (para la sesión actual)
             alias vitest='bun test'
             alias vit='bun test'

            # Mensaje de bienvenida
            echo -e "\n\033[32m¡Bienvenido a tu entorno de desarrollo Bun con Nix! 🥟\033[0m"
            echo -e "Herramientas Bun listas: bun, TypeScript, ESLint, Prettier y más."
            echo -e "Terminal mejorada: starship con tema personalizado, zoxide, direnv activados.\n"
            echo -e "\033[34mComandos útiles:\033[0m"
            echo -e "  bun init        - Inicializar proyecto"
            echo -e "  bun install     - Instalar dependencias"
            echo -e "  bun run dev     - Ejecutar en modo desarrollo"
            echo -e "  bun test        - Ejecutar tests"
            echo -e "  bun run build   - Construir proyecto"
            echo -e "  bun run lint    - Linting"
            echo -e "  bun run format  - Formatear código\n"
          '';
        };
      });
    };
}
