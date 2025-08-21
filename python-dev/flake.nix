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
            zsh starship oh-my-zsh

            # Terminal utilities
            micro tmux direnv bat fzf zoxide eza ripgrep

            # DevOps / Sysadmin
            git jq yq httpie

            # Python y herramientas
            pythonEnv
            pythonTools
          ] ++ zshPlugins;

        in
        pkgs.mkShell {
          packages = myTools;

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
            # Alias específicos para Python
            # -----------------------------------------------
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

            # Mensaje de bienvenida
            echo -e "\n${pkgs.lib.terminal.green}¡Bienvenido a tu entorno de desarrollo Python con Nix! 🐍${pkgs.lib.terminal.normal}"
            echo -e "Herramientas Python listas: uv, black, ruff, mypy, pytest y más.\n"
            echo -e "${pkgs.lib.terminal.blue}Comandos útiles:${pkgs.lib.terminal.normal}"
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
