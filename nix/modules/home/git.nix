{ config, ... }:

{
  programs.git = {
    enable = true;

    signing = {
      signByDefault = true;
      key = config.programs.gpg.settings.default-key;
    };

    ignores = [
      ".aider*"
      ".claude"
      ".metals"
    ];

    settings = {
      user = {
        email = "me@pmn.co";
        name = "Pradyuman Vig";
      };

      github = {
        user = "pradyuman";
      };
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };
}
