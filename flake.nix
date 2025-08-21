{
  description = "Nix templates for different programming languages and development environments";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f system);
    in {
      # Templates para diferentes lenguajes
      templates = {
        # Template para Python
        python = {
          path = ./python-dev;
          description = "Python development environment with uv, black, flake8, and mypy";
          welcomeText = ''
            # Python Development Environment

            This template provides a Python development environment with:
            - Python 3 with uv for package management
            - Code formatting with black
            - Linting with flake8
            - Type checking with mypy
            - Enhanced terminal with starship and zsh plugins

            ## Usage
            ```bash
            # Activate the development shell
            nix develop

            # Install dependencies with uv
            uv add <package-name>

            # Run your Python code
            python main.py
            '';
        };

        # Template para Go
        go = {
          path = ./go-dev;
          description = "Go development environment with gopls, delve, and enhanced tooling";
          welcomeText = ''
            # Go Development Environment

            This template provides a Go development environment with:
            - Go with gopls for language server
            - Delve for debugging
            - Enhanced terminal with starship and zsh plugins
            - Git and development tools

            ## Usage
            ```bash
            # Activate the development shell
            nix develop

            # Initialize a new Go module
            go mod init myproject

            # Run your Go code
            go run main.go
            '';
        };

        # Template para Node.js
        nodejs = {
          path = ./nodejs-dev;
          description = "Node.js development environment with TypeScript, ESLint, and Prettier";
          welcomeText = ''
            # Node.js Development Environment

            This template provides a Node.js development environment with:
            - Node.js with TypeScript support
            - ESLint for linting
            - Prettier for code formatting
            - pnpm and yarn for package management
            - Enhanced terminal with starship and zsh plugins

            ## Usage
            ```bash
            # Activate the development shell
            nix develop

            # Initialize a new Node.js project
            npm init -y

            # Install dependencies
            pnpm install
            # or
            yarn install
            '';
        };

        # Template para Bun
        bun = {
          path = ./bun-dev;
          description = "Bun development environment with TypeScript and modern tooling";
          welcomeText = ''
            # Bun Development Environment

            This template provides a Bun development environment with:
            - Bun runtime and package manager
            - TypeScript support
            - Enhanced terminal with starship and zsh plugins
            - Modern development tools

            ## Usage
            ```bash
            # Activate the development shell
            nix develop

            # Initialize a new Bun project
            bun init

            # Install dependencies
            bun install

            # Run your code
            bun run dev
            '';
        };

        # Template para desarrollo general (el anterior)
        dev-shell = {
          path = ./templates;
          description = "Complete development environment with Go, Python, Node.js, and enhanced tooling";
          welcomeText = ''
            # Complete Development Environment

            This template provides a comprehensive development environment with:
            - Go with gopls and delve
            - Python with uv, black, flake8, and mypy
            - Node.js with TypeScript, ESLint, and Prettier
            - Enhanced terminal with starship and zsh plugins
            - Git, Ansible, and development tools

            ## Usage
            ```bash
            # Activate the development shell
            nix develop

            # All tools are available in your shell
            go version
            python --version
            node --version
            '';
        };
      };

      # También proporcionamos shells de desarrollo
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config = { allowUnfree = true; };
          };
        in {
          # Shell de desarrollo general
          default = pkgs.mkShell {
            buildInputs = with pkgs; [
              git
              nix
              nixpkgs-fmt
            ];
            shellHook = ''
              echo "🚀 Nix Templates - Development Environment"
              echo ""
              echo "Available templates:"
              echo "  python    - Python development with uv"
              echo "  go        - Go development with gopls"
              echo "  nodejs    - Node.js development with TypeScript"
              echo "  bun       - Bun development environment"
              echo "  dev-shell - Complete development environment"
              echo ""
              echo "Usage: nix flake init -t github:msyo19/nix-templates#<template-name>"
            '';
          };
        });
    };
}
