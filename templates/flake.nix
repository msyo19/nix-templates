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
            zsh starship oh-my-zsh

            # Terminal utilities
            micro tmux direnv bat fzf zoxide eza ripgrep

            # DevOps / Sysadmin
            git jq yq httpie ansible

            # Lenguajes
            go gopls delve
            nodejs typescript eslint prettier
            nodePackages.pnpm
            (pkgs.yarn.override { nodejs = pkgs.nodejs; })

            # Python moderno
            pythonEnv
          ] ++ zshPlugins;

        in
        pkgs.mkShell {
          packages = myTools;

          shellHook = ''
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
            # Alias
            # -----------------------------------------------
            alias ls='eza --icons -lah'
            alias cat='bat'
            alias v='micro'
            alias e='micro'
            alias nano='micro'
            alias rg='rg --json'

            # Mensaje de bienvenida
            echo -e "\n${pkgs.lib.terminal.green}¡Bienvenido a tu entorno de desarrollo reproducible con Nix! 🚀${pkgs.lib.terminal.normal}"
            echo -e "Herramientas listas: Go, Python (uv), Node.js, Git, Ansible y más.\n"
          '';
        });
    };
}
