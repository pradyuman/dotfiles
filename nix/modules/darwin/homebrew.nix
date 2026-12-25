{ config, ... }:

{
  homebrew = {
    enable = true;

    onActivation.cleanup = "uninstall";
    taps = builtins.attrNames config.nix-homebrew.taps;

    casks = [
      "1password"
      "antigravity"
      "aside"
      "claude"
      "cleanshot"
      "codex-app"
      "cursor"
      "discord"
      "figma"
      "ghostty"
      "grok-bot"
      "microsoft-office"
      "music-presence"
      "notion"
      "numi"
      "rex-app"
      "tableplus"
      "wallspace"
      "work-louder-input"
    ];

    masApps = {
      "1Password for Safari" = 1569813296;
      "Things 3" = 904280696;
    };
  };
}
