{
  fileSystems."/home/viminaria/dev" = {
    device = "//10.128.1.10/dev";
    fsType = "cifs";
    options = [ "x-systemd.automount,noauto,x-systemd.idle-timeout=600,x-systemd.mount-timeout=15" "uid=1000,gid=1000" "file_mode=0757,dir_mode=0757,credentials=/etc/nixos/smb-secrets"];
  };

  fileSystems."/home/viminaria/Share" = {
    device = "//10.128.1.10/Share";
    fsType = "cifs";
    options = [ "x-systemd.automount,noauto,x-systemd.idle-timeout=600,x-systemd.mount-timeout=15" "uid=1000,gid=1000" "file_mode=0757,dir_mode=0757,credentials=/etc/nixos/smb-secrets" ];
  };
}
