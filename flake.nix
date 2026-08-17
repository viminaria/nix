{
  description = "Nix Hyprland";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland/v0.56.1";
    noctalia.url = "github:noctalia-dev/noctalia";
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    hyprland,
    ...
  }:{
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs;};
      modules = [
        ./configuration.nix
        ./hardware-configuration.nix
      ];
    };
  };
}
