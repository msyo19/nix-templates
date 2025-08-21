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

          # Plugins Zsh
          zshPlugins = with pkgs; [
            zsh-autosuggestions
            zsh-syntax-highlighting
          ];

          # Herramientas específicas para Go
          goTools = with pkgs; [
            # Go y herramientas de desarrollo
            go gopls delve
            goreleaser
            golangci-lint
            go-tools
            
            # Herramientas adicionales para Go
            air  # Hot reload para Go
            richgo  # Test runner con colores
            gomodifytags  # Modificar tags de structs
            gotests  # Generar tests
            mockgen  # Generar mocks
          ];

          # Herramientas de terminal y desarrollo
          myTools = with pkgs; [
            # Shell y prompt
            zsh starship oh-my-zsh

            # Terminal utilities
            micro tmux direnv bat fzf zoxide eza ripgrep

            # DevOps / Sysadmin
            git jq yq httpie

            # Herramientas Go
            goTools
          ] ++ zshPlugins;

        in
        pkgs.mkShell {
          packages = myTools;

          shellHook = ''
            # -----------------------------------------------
            # Configuración específica para Go
            # -----------------------------------------------
            export GOPATH="$HOME/go"
            export GOROOT="${pkgs.go}/share/go"
            export PATH="$GOPATH/bin:$PATH"
            
            # Configurar Go modules
            export GO111MODULE=on
            export GOPROXY=direct
            
            # -----------------------------------------------
            # Starship + Zsh Plugins
            # -----------------------------------------------
            export ZSH=${pkgs.oh-my-zsh}/share/oh-my-zsh
            ZSH_CUSTOM="$ZSH/custom"

            if [ -n "$ZSH_VERSION" ]; then
              eval "$(starship init zsh)"
              eval "$(zoxide init zsh)"
              eval "$(direnv hook zsh)"

              # Plugins
              source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
              source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
            fi

            # -----------------------------------------------
            # Alias específicos para Go
            # -----------------------------------------------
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
            alias gtm='go test -v -run'
            alias goc='go clean'
            alias gom='go mod'
            alias gog='go get'
            alias goi='go install'
            alias gow='go work'
            
            # Alias para herramientas Go
            alias air='air'
            alias richgo='richgo'
            alias golint='golangci-lint run'

            # Mensaje de bienvenida
            echo -e "\n${pkgs.lib.terminal.green}¡Bienvenido a tu entorno de desarrollo Go con Nix! 🚀${pkgs.lib.terminal.normal}"
            echo -e "Herramientas Go listas: go, gopls, delve, air, golangci-lint y más.\n"
            echo -e "${pkgs.lib.terminal.blue}Comandos útiles:${pkgs.lib.terminal.normal}"
            echo -e "  go run .     - Ejecutar aplicación"
            echo -e "  go test      - Ejecutar tests"
            echo -e "  air          - Hot reload"
            echo -e "  golint       - Linting"
            echo -e "  gopls        - Language server\n"
          '';
        });
    };
}
