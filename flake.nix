{
  description = "Main flake configuration";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };
  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      fenix,
      home-manager,
      ...
    }:
    let
      system = "x86_64-linux";
      packages.x86_64-linux.default = fenix.packages.x86_64.linux.minimal.toolchain;
      sys = "/modules/system";
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations.dev = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit pkgs-unstable; };
        modules = [
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit pkgs-unstable; };
            home-manager.users."manuel" = import ./${sys}/home.nix;
          }
          ./${sys}/configuration.nix
          ./${sys}/hardware-configuration.nix
          ./${sys}/gnome.nix
          ({ prev, ... }: { nixpkgs.overlays = [ fenix.overlays.default ]; })
        ];
      };
    };
}
