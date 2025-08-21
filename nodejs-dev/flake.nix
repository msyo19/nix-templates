{
  description = "Development shell: Node.js with enhanced terminal.";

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

          # Herramientas específicas para Node.js
          nodeTools = with pkgs; [
            # Node.js y gestores de paquetes
            nodejs
            nodePackages.pnpm
            (pkgs.yarn.override { nodejs = pkgs.nodejs; })
            bun
            
            # Herramientas de desarrollo
            typescript
            eslint
            prettier
            ts-node
            tsx
            
            # Herramientas adicionales
            nodePackages.npm-check-updates
            nodePackages.nodemon
            nodePackages.npm-run-all
            nodePackages.cross-env
            nodePackages.dotenv-cli
            nodePackages.http-server
            nodePackages.live-server
            nodePackages.json-server
            nodePackages.typescript-eslint
            nodePackages.eslint-config-prettier
            nodePackages.eslint-plugin-prettier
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

             # Node.js y herramientas
             nodeTools
           ] ++ zshPlugins;

        in
        pkgs.mkShell {
          buildInputs = myTools;

          shellHook = ''
            # -----------------------------------------------
            # Configuración específica para Node.js
            # -----------------------------------------------
            export NODE_ENV=development
            export NPM_CONFIG_CACHE="$HOME/.npm"
            export YARN_CACHE_FOLDER="$HOME/.cache/yarn"
            export PNPM_HOME="$HOME/.local/share/pnpm"
            export PATH="$PNPM_HOME:$PATH"
            
            # Configurar Bun
            export BUN_INSTALL="$HOME/.bun"
            export PATH="$BUN_INSTALL/bin:$PATH"
            
            # -----------------------------------------------
            # Configurar Starship con tema personalizado
            # -----------------------------------------------
            export STARSHIP_CONFIG="$HOME/.config/starship.toml"
            mkdir -p "$HOME/.config"
            
            # Crear configuración de Starship para Node.js
            cat > "$STARSHIP_CONFIG" << 'EOF'
 # Configuración de Starship para desarrollo Node.js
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

# Módulo Package.json
[custom.package]
command = "node -p \"require('./package.json').version\" 2>/dev/null"
when = "test -f package.json"
style = "bold yellow"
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
             if [ -f "$ZSHRC" ] && ! grep -q "# Nix Templates Node.js Dev" "$ZSHRC"; then
               cp "$ZSHRC" "$ZSHRC.backup.$(date +%Y%m%d_%H%M%S)"
             fi
             
             # Agregar configuración al .zshrc si no existe
             if ! grep -q "# Nix Templates Node.js Dev" "$ZSHRC"; then
               cat >> "$ZSHRC" << 'ZSHRC_EOF'

# ========================================
# Nix Templates Node.js Dev Configuration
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

# Alias para Node.js
alias node='node'
alias npm='npm'
alias npx='npx'
alias yarn='yarn'
alias pnpm='pnpm'
alias bun='bun'

# Alias para desarrollo
alias dev='npm run dev'
alias start='npm start'
alias build='npm run build'
alias test='npm test'
alias lint='npm run lint'
alias format='npm run format'

# Alias para TypeScript
alias ts='ts-node'
alias tsc='tsc'
alias tsx='tsx'

# Alias para herramientas
alias ncu='npx npm-check-updates'
alias nodemon='nodemon'
alias http='http-server'
alias live='live-server'
alias json='json-server'

# Configuración específica para Node.js
export NODE_ENV=development
export NPM_CONFIG_CACHE="$HOME/.npm"
export YARN_CACHE_FOLDER="$HOME/.cache/yarn"
export PNPM_HOME="$HOME/.local/share/pnpm"
export PATH="$PNPM_HOME:$PATH"
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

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
             # Alias específicos para Node.js (para la sesión actual)
             # -----------------------------------------------
             alias ls='eza --icons -lah'
             alias cat='bat'
             alias v='micro'
             alias e='micro'
             alias nano='micro'
             alias rg='rg --json'
             
             # Alias para Node.js (para la sesión actual)
             alias node='node'
             alias npm='npm'
             alias npx='npx'
             alias yarn='yarn'
             alias pnpm='pnpm'
             alias bun='bun'
             
             # Alias para desarrollo (para la sesión actual)
             alias dev='npm run dev'
             alias start='npm start'
             alias build='npm run build'
             alias test='npm test'
             alias lint='npm run lint'
             alias format='npm run format'
             
             # Alias para TypeScript (para la sesión actual)
             alias ts='ts-node'
             alias tsc='tsc'
             alias tsx='tsx'
             
             # Alias para herramientas (para la sesión actual)
             alias ncu='npx npm-check-updates'
             alias nodemon='nodemon'
             alias http='http-server'
             alias live='live-server'
             alias json='json-server'

            # Mensaje de bienvenida
            echo -e "\n\033[32m¡Bienvenido a tu entorno de desarrollo Node.js con Nix! 🟢\033[0m"
            echo -e "Herramientas Node.js listas: npm, yarn, pnpm, bun, TypeScript y más."
            echo -e "Terminal mejorada: starship con tema personalizado, zoxide, direnv activados.\n"
            echo -e "\033[34mComandos útiles:\033[0m"
            echo -e "  npm init        - Inicializar proyecto"
            echo -e "  npm install     - Instalar dependencias"
            echo -e "  npm run dev     - Ejecutar en modo desarrollo"
            echo -e "  npm test        - Ejecutar tests"
            echo -e "  tsc             - Compilar TypeScript"
            echo -e "  eslint .        - Linting"
            echo -e "  prettier .      - Formatear código\n"
          '';
        });
    };

  # Template configuration for nix flake init
  templates = {
    nodejs = {
      description = "Node.js development environment with enhanced terminal";
      path = ./nodejs-dev;
    };
  };
}
