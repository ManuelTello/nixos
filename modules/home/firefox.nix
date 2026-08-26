{ pkgs, ... }:
{
  programs.firefox = {
    enable = true;
    package = pkgs.firefox;
    policies = {
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          installation_mode = "force_installed";
          install_url = "https://mozilla.org";
        };
      };
    };
    profiles.default = {
      settings = {
        "extensions.autoDisableScopes" = 0;
      };
    };
  };
}
