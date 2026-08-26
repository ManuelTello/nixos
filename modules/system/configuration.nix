{ config, pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  zramSwap = {
    enable = true;
    algorithm = "zstd";
  };

  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  services.flatpak.enable = true;
  hardware.nvidia = {
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    modesetting.enable = true;
  };

  virtualisation.docker.enable = true;

  console.keyMap = "la-latin1";
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.nm-applet.enable = true;
  programs.nix-ld.enable = true;
  programs.java.enable = true;
  programs.java.package = pkgs.jdk21;
  programs.firefox.enable = true;

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
  users.extraGroups.vboxusers.members = [ "manuel" ];

  services.spice-vdagentd.enable = true;
  services.qemuGuest.enable = true;
  services.printing.enable = true;
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  time.timeZone = "America/Argentina/Buenos_Aires";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_AR.UTF-8";
    LC_IDENTIFICATION = "es_AR.UTF-8";
    LC_MEASUREMENT = "es_AR.UTF-8";
    LC_MONETARY = "es_AR.UTF-8";
    LC_NAME = "es_AR.UTF-8";
    LC_NUMERIC = "es_AR.UTF-8";
    LC_PAPER = "es_AR.UTF-8";
    LC_TELEPHONE = "es_AR.UTF-8";
    LC_TIME = "es_AR.UTF-8";
  };

  users.users."manuel" = {
    isNormalUser = true;
    description = "Manuel";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "dialout"
    ];
  };

  environment.systemPackages = with pkgs; [
    stdenv.cc.cc
    stdenv.cc.cc.lib
    openssl
    zlib
    wget
    git
    go
    clang
    dotnetCorePackages.sdk_10_0_1xx
    rust-analyzer-nightly
    jdk
    delve
    go
    gcc
    rustup
    nil
    fpc
    nodejs_26
    openjdk8
    htop
    btop
    nvibrant
    unzip
    sassc
    glib
    (pkgs.fenix.complete.withComponents [
      "cargo"
      "clippy"
      "rust-src"
      "rustc"
      "rustfmt"
    ])
    (pkgs.python3.withPackages (python-pkgs: [
      python-pkgs.pandas
      python-pkgs.requests
    ]))
  ];

  fonts.packages = with pkgs; [
    maple-mono.NF
    cascadia-code
    fira-code
    googlesans-code
    jetbrains-mono
    intel-one-mono
    fantasque-sans-mono
  ];

  environment = {
    sessionVariables = {
      #GTK_USE_PORTAL = 1;
      #XDG_CURRENT_DESKTOP = "KDE";
      #_JAVA-OPTIONS = "-Dawt.toolkit.name=WLToolkit -Dglass.platform=Wayland";
    };
  };

  system.stateVersion = "26.05";
}
