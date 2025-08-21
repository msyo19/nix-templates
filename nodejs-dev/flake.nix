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
            zsh starship oh-my-zsh

            # Terminal utilities
            micro tmux direnv bat fzf zoxide eza ripgrep

            # DevOps / Sysadmin
            git jq yq httpie

            # Node.js y herramientas
            nodeTools
          ] ++ zshPlugins;

        in
        pkgs.mkShell {
          packages = myTools;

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
            # Alias específicos para Node.js
            # -----------------------------------------------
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

            # Mensaje de bienvenida
            echo -e "\n${pkgs.lib.terminal.green}¡Bienvenido a tu entorno de desarrollo Node.js con Nix! 🟢${pkgs.lib.terminal.normal}"
            echo -e "Herramientas Node.js listas: npm, yarn, pnpm, bun, TypeScript y más.\n"
            echo -e "${pkgs.lib.terminal.blue}Comandos útiles:${pkgs.lib.terminal.normal}"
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
