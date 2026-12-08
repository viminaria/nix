{ config, pkgs, ...}:

{  
  home.username = "viminaria";
  home.homeDirectory = "/home/viminaria";
  home.stateVersion = "26.05";

  services.ssh-agent.enable = true;
  programs.git = {
    enable = true;
    signing.signByDefault = true;
    signing.key = "/home/viminaria/.ssh/id_ed25519.pub";
    settings = {
      gpg.format = "ssh";
    };
  };
}
