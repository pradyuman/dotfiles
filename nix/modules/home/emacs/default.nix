{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

let
  emacsPkg =
    with pkgs;
    (emacsPackagesFor emacs).emacsWithPackages (
      epkgs: with epkgs; [
        ghostel
        evil-ghostel
        treesit-grammars.with-all-grammars
      ]
    );
in
{

  home = {
    packages = with pkgs; [
      # Emacs
      emacsPkg

      # For Doom modules
      coreutils-prefixed # :emacs dired
      nixd # : lang nix (language server)
      nixfmt # :lang nix
      pandoc # :lang markdown
      shellcheck # :lang sh
      shfmt # :lang sh

      # For Rust
      rust-analyzer
    ];

    shellAliases = {
      e = "emacsclient -n";
      erestart = "launchctl kickstart -k gui/$UID/org.nix-community.home.emacs";
    };

    activation.installDoomEmacs = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      run ${pkgs.rsync}/bin/rsync \
        -av \
        --delete \
        --exclude=.local/ \
        --exclude=auto-save-list/ \
        --chmod=D2755,F744 \
        ${inputs.doomemacs}/ \
        ${config.xdg.configHome}/emacs/
    '';
  };

  programs.zsh.envExtra = ''
    export PATH="${config.xdg.configHome}/emacs/bin:$PATH"
  '';

  xdg.configFile."doom" = {
    source = ./doom;
    force = true;
  };

  launchd.agents.emacs = {
    enable = true;
    config = {
      ProgramArguments = [
        "${pkgs.bash}/bin/bash"
        "-l"
        "-c"
        "${emacsPkg}/bin/emacs --fg-daemon"
      ];
      StandardErrorPath = "${config.home.homeDirectory}/Library/Logs/emacs-daemon.stderr.log";
      StandardOutPath = "${config.home.homeDirectory}/Library/Logs/emacs-daemon.stdout.log";
      RunAtLoad = true;
      KeepAlive = true;
    };
  };

}
