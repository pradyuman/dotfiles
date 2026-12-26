{ pkgs, lib, ... }:

{
  programs.gpg = {
    enable = true;
    settings.default-key = "4378CA1B422BBB4C";
  };

  services.gpg-agent = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    enable = true;
    pinentry.package = pkgs.pinentry_mac;
  };
}
