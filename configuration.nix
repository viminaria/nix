{ config, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./smb.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Helsinki";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "fi_FI.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."viminaria" = {
    isNormalUser = true;
    description = "viminaria";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      tree
      git
      protonplus
      keepassxc
      opencode
      orca-slicer
      chromium
      spotify
      easyeffects
      grim
      slurp
      fastfetch
      rocmPackages.rocm-smi
      opentabletdriver
      anki
      starship
    ];
  };


  programs.firefox.enable = true;
  programs.git.enable = true;
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };
  programs.steam = {
    enable = true;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim
    wget
    cmake
    gcc
    ripgrep
    unzip
    nodejs_24
    go
    neovim
    nautilus
    wl-clipboard
    ghostty
    btop
    lact
    vesktop
    (discord.override {
      withVencord = true;
    })
    kubectl
    talosctl
    fluxcd
    nwg-look
    uv
    python3
    rustup
  ];
  
  # SERVICES

  systemd.services.lact = {
    description = "AMDGPU Control Daemon";
    after = ["multi-user.target"];
    wantedBy = ["multi-user.target"];
    serviceConfig = {
      ExecStart = "${pkgs.lact}/bin/lact daemon";
    };
    enable = true;
  };

  services.openssh.enable = true;
  services.displayManager.ly.enable = true;

  networking.firewall.enable = false;

  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "26.05";

}
