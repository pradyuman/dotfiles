{ pkgs, ... }:

{
  imports = [
    ./emacs
    ./git.nix
    ./gh.nix
    ./ghostty.nix
    ./gpg.nix
    ./nvim
    ./orion.nix
    ./ssh.nix
    ./vim.nix
    ./vscode.nix
    ./zellij.nix
    ./zsh.nix
  ];

  home.sessionVariables.EDITOR = "nvim";

  home.packages = with pkgs; [
    # Utils
    fd
    just
    nmap
    ripgrep
    unzip
    wget

    # Node
    bun
    nodejs
    pnpm

    # Typescript
    typescript
    biome

    # Rust
    cargo
    clippy
    rustc
    rustfmt

    # LLM
    antigravity-cli
    claude-code
    codex
    ollama
    opencode
  ];

  programs = {
    bat.enable = true;
    eza.enable = true;
    fzf.enable = true;
    htop.enable = true;
    jq.enable = true;
    starship.enable = true;
    zoxide.enable = true;
  };
}
