{
  description = "Development shell: Go with enhanced terminal.";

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
               go
               gopls
               delve
               golangci-lint
               air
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
                               # NerdFonts para iconos
                pkgs.nerd-fonts.jetbrains-mono
                pkgs.nerd-fonts.fira-code
                pkgs.nerd-fonts.hack
             ];

            shellHook = ''
              # Configuración específica para Go
              export GOPATH="$HOME/go"
              export GOROOT="${pkgs.go}/share/go"
              export PATH="$GOPATH/bin:$PATH"
              export GO111MODULE=on
              export GOPROXY=direct
              
                             # Configurar shell y herramientas
               
                                              # Configurar NerdFonts para iconos
               export FONTCONFIG_PATH="${pkgs.nerd-fonts.jetbrains-mono}/etc/fonts:${pkgs.nerd-fonts.fira-code}/etc/fonts:${pkgs.nerd-fonts.hack}/etc/fonts"
               
               # Configuración adicional para macOS
               if [[ "$OSTYPE" == "darwin"* ]]; then
                 export FONTCONFIG_FILE="${pkgs.fontconfig}/etc/fonts/fonts.conf"
                 export DYLD_LIBRARY_PATH="${pkgs.fontconfig}/lib:$DYLD_LIBRARY_PATH"
               fi

              # Configurar Starship con tema personalizado
              export STARSHIP_CONFIG="$HOME/.config/starship.toml"
              mkdir -p "$HOME/.config"
              
              # Crear configuración de Starship
              cat > "$STARSHIP_CONFIG" << 'EOF'
 # Configuración de Starship para desarrollo Go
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

                             # Configurar .zshrc para persistencia
               ZSHRC="$HOME/.zshrc"
               
               # Crear backup del .zshrc original si existe
               if [ -f "$ZSHRC" ] && ! grep -q "# Nix Templates Go Dev" "$ZSHRC"; then
                 cp "$ZSHRC" "$ZSHRC.backup.$(date +%Y%m%d_%H%M%S)"
               fi
               
               # Agregar configuración al .zshrc si no existe
               if ! grep -q "# Nix Templates Go Dev" "$ZSHRC"; then
                 cat >> "$ZSHRC" << 'ZSHRC_EOF'

# ========================================
# Nix Templates Go Dev Configuration
# ========================================

# Configurar Starship
export STARSHIP_CONFIG="$HOME/.config/starship.toml"

# Inicializar herramientas
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(direnv hook zsh)"

# Alias generales
alias ls='eza --icons -lah'
alias cat='bat'
alias v='micro'
alias e='micro'
alias nano='micro'
alias rg='rg --json'

# Alias para Go
alias gb='go build'
alias gr='go run'
alias gt='go test'
alias gtv='go test -v'
alias gtc='go test -cover'
alias goc='go clean'
alias gom='go mod'
alias gog='go get'
alias goi='go install'
alias golint='golangci-lint run'
alias air='air'

# Configuración específica para Go
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"
export GO111MODULE=on
export GOPROXY=direct

ZSHRC_EOF
               fi
               
               # Detectar el shell y configurar starship y herramientas
               if [ -n "$ZSH_VERSION" ]; then
                 # Configuración para Zsh
                 eval "$(starship init zsh)"
                 eval "$(zoxide init zsh)"
                 eval "$(direnv hook zsh)"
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

               # Alias (para la sesión actual)
               alias ls='eza --icons -lah'
               alias cat='bat'
               alias v='micro'
               alias e='micro'
               alias nano='micro'
               alias rg='rg --json'
               
               # Alias para Go (para la sesión actual)
               alias gb='go build'
               alias gr='go run'
               alias gt='go test'
               alias gtv='go test -v'
               alias gtc='go test -cover'
               alias goc='go clean'
               alias gom='go mod'
               alias gog='go get'
               alias goi='go install'
               alias golint='golangci-lint run'
               alias air='air'

              # Mensaje de bienvenida
              echo -e "\n\033[32m¡Bienvenido a tu entorno de desarrollo Go con Nix! 🚀\033[0m"
              echo -e "Herramientas Go listas: go, gopls, delve, air, golangci-lint y más."
              echo -e "Terminal mejorada: starship con tema personalizado, zoxide, direnv activados.\n"
              echo -e "\033[34mComandos útiles:\033[0m"
              echo -e "  go run .     - Ejecutar aplicación"
              echo -e "  go test      - Ejecutar tests"
              echo -e "  air          - Hot reload"
              echo -e "  golint       - Linting"
              echo -e "  gopls        - Language server"
              echo -e "  z <dir>      - Navegación rápida con zoxide\n"
            '';
          };
        });
    };
}
