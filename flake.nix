{
  description = "Nix Hyprland";
  inputs = {
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    luciole.url = "github:noctalia-dev/luciole";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    nix-cachyos-kernel,
    home-manager,
    ...
  }:{
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs;};
      modules = [
        (
	  {pkgs, ...}:
	  {
	    nixpkgs.overlays = [ nix-cachyos-kernel.overlays.pinned ];
	    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-zen4;
	  }
	)
        ./configuration.nix
        ./hardware-configuration.nix
	home-manager.nixosModules.home-manager {
	  home-manager = {
	    useGlobalPkgs = true;
	    useUserPackages = true;
	    extraSpecialArgs = { inherit inputs; };
	    users.viminaria = ./home.nix;
	  };
	}
      ];
    };
  };
}
