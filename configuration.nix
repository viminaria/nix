{ config, pkgs, inputs, ... }: 

{
  imports =
    [
      ./smb.nix
      inputs.noctalia-greeter.nixosModules.default
      inputs.luciole.nixosModules.default
    ];
  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelParams = [ "pcie_port_pm=off" "pcie_aspm.policy=performance" ];
  boot.kernel.sysctl = {
    "vm.swappiness" = 30;
  };
  #boot.kernelPackages = pkgs.linuxPackages_latest;

  # Enable networking
  networking = {
    hostName = "nixos";
    networkmanager = {
      enable = true;
      dns = "none";
    };
    nameservers = ["9.9.9.9" "10.128.1.202"];
    useDHCP = false;
    dhcpcd.enable = false;
  };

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
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      protonplus
      keepassxc
      opencode
      opencode-desktop
      orca-slicer
      spotify
      easyeffects
      grim
      slurp
      tesseract
      ffmpeg
      wl-screenrec
      fastfetch
      starship
      obsidian
      vlc
      darktable
      flatpak
      bottles
      openrgb
      loupe
      osu-lazer-bin
      terraform
      terraform-ls
      awscli2
      wlroots
      librewolf
      fio
      unsloth-desktop
      k3d
      rancher
      glab
      sops
    ];
  };
  nixpkgs.config.rocmSupport = true;
  environment.variables.AMD_VULKAN_ICD = "RADV";
  programs.firefox.enable = true;
  programs.uwsm.enable = true;
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };
  programs.luciole.enable = true;
  programs.steam = {
    enable = true;
  };
  programs.obs-studio = {
  enable = true;
  plugins = with pkgs.obs-studio-plugins; [
    wlrobs
    obs-backgroundremoval
    obs-pipewire-audio-capture
    obs-vaapi
    obs-gstreamer
    obs-vkcapture
    input-overlay
    obs-tuna
    ];
  };
  programs.nix-ld.enable = true;
  programs.gamemode.enable = true;
  programs.gphoto2.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    cmake
    gcc
    glaze
    ripgrep
    fd
    unzip
    nodejs_24
    go
    glib
    neovim
    tree
    tree-sitter
    nautilus
    wl-clipboard
    ghostty
    (btop.override {
      rocmSupport = true;
    })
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
    (prismlauncher.override {
      jdks = [
	zulu25
	jdk25
      ];
    })
    xsetroot
    polkit
    qmk
    via
    docker
    docker-compose
    bat
    delta
    jq
    hyprcursor
    chromium
    fzf
    rocmPackages.rocm-smi
    zoxide
    eza
    hyprshutdown
    mangohud
  ];
  
  # SERVICES
  services.displayManager.noctalia-greeter = {
    enable = true;
  };
  systemd.services.lact = {
    description = "AMDGPU Control Daemon";
    after = ["multi-user.target"];
    wantedBy = ["multi-user.target"];
    serviceConfig = {
      ExecStart = "${pkgs.lact}/bin/lact daemon";
    };
    enable = true;
  };
  systemd.services.opentabletdriver.enable = true;
  services.openssh.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.udisks2.enable = true;
  services.udev.packages = [ 
    pkgs.via
    pkgs.gphoto2
  ];
  services.pipewire.extraConfig.pipewire."92-low-latency" = {
    "context.properties" = {
      "default.clock.rate" = 48000;
      "default.clock.quantum" = 128;
      "default.clock.min-quantum" = 128;
      "default.clock.max-quantum" = 128;
      "default.clock.force-quantum" = 128;
    };
  };

  services.pipewire.extraConfig.pipewire-pulse."92-low-latency-pulse" = {
    "pulse.properties" = {
      "pulse.min.req" = "128/48000";
      "pulse.default.req" = "128/48000";
      "pulse.max.req" = "128/48000";
      "pulse.min.quantum" = "128/48000";
    };
    "stream.properties" = {
      "node.quantum" = "128/48000";
      "node.force-quantum" = 128;
      "node.latency" = "128/48000";
      "resample.quality" = 1;
    };
  };

  services.pipewire.wireplumber.extraConfig."50-alsa-latency" = {
    "monitor.alsa.properties" = {
      period-size = 128;
      headroom = 128;
    };
  };
  services.gvfs.enable = true;
  virtualisation.docker.enable = true;

  networking.firewall.enable = false;

  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "26.05";

}
