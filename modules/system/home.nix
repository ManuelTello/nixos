{
  pkgs,
  pkgs-unstable,
  ...
}:
{
  home.stateVersion = "26.05";
  home.packages = [
    pkgs.gnome-tweaks
    pkgs.adw-gtk3
    pkgs.jetbrains.idea
    pkgs.jetbrains.rider
    pkgs.jetbrains.datagrip
    pkgs.arduino-ide
    pkgs.emacs
    pkgs.zellij
    pkgs.qbittorrent
    pkgs.netbeans
    pkgs.gnomeExtensions.appindicator
    pkgs.gnomeExtensions.dash-to-dock
    pkgs.onlyoffice-desktopeditors
    pkgs-unstable.gram
    pkgs-unstable.discord
    pkgs-unstable.telegram-desktop
  ];

  imports = [
    ../home/mpv.nix
    ../home/firefox.nix
    ../home/git.nix
    ../home/vscode.nix
    ../home/docker.nix
    ../home/dconf.nix
  ];
}
