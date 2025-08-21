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

          # Plugins Zsh
          zshPlugins = with pkgs; [
            zsh-autosuggestions
            zsh-syntax-highlighting
          ];

          # Herramientas específicas para Bun
          bunTools = with pkgs; [
            # Bun runtime y herramientas
            bun
            
            # Herramientas de desarrollo para Bun
            typescript
            eslint
            prettier
            
            # Herramientas adicionales
            nodePackages.npm-check-updates
            nodePackages.cross-env
            nodePackages.dotenv-cli
            nodePackages.http-server
            nodePackages.live-server
            nodePackages.json-server
            nodePackages.typescript-eslint
            nodePackages.eslint-config-prettier
            nodePackages.eslint-plugin-prettier
            
            # Herramientas de testing para Bun
            nodePackages.vitest
            nodePackages.happy-dom
            nodePackages.jsdom
          ];

          # Herramientas de terminal y desarrollo
          myTools = with pkgs; [
            # Shell y prompt
            zsh starship oh-my-zsh

            # Terminal utilities
            micro tmux direnv bat fzf zoxide eza ripgrep

            # DevOps / Sysadmin
            git jq yq httpie

            # Bun y herramientas
            bunTools
          ] ++ zshPlugins;

        in
        pkgs.mkShell {
          packages = myTools;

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
            # Alias específicos para Bun
            # -----------------------------------------------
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

            # Mensaje de bienvenida
            echo -e "\n${pkgs.lib.terminal.green}¡Bienvenido a tu entorno de desarrollo Bun con Nix! 🥟${pkgs.lib.terminal.normal}"
            echo -e "Herramientas Bun listas: bun, TypeScript, ESLint, Prettier y más.\n"
            echo -e "${pkgs.lib.terminal.blue}Comandos útiles:${pkgs.lib.terminal.normal}"
            echo -e "  bun init        - Inicializar proyecto"
            echo -e "  bun install     - Instalar dependencias"
            echo -e "  bun run dev     - Ejecutar en modo desarrollo"
            echo -e "  bun test        - Ejecutar tests"
            echo -e "  bun run build   - Construir proyecto"
            echo -e "  bun run lint    - Linting"
            echo -e "  bun run format  - Formatear código\n"
          '';
        });
    };
}
