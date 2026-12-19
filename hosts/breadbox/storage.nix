{
  # The WD_BLACK SN850X also holds Gigadisk. Keep the Windows ESP on the
  # Intel drive independent and use only the dedicated NixOS ESP here.
  fileSystems = {
    "/" = {
      device = "/dev/disk/by-uuid/513bc67e-bab1-45b7-96b2-50675846b2c7";
      fsType = "ext4";
    };
    "/boot" = {
      device = "/dev/disk/by-uuid/7EC2-A933";
      fsType = "vfat";
      options = [ "umask=0077" ];
    };
    "/mnt/gigadisk" = {
      device = "/dev/disk/by-uuid/22E600A86FE85315";
      fsType = "ntfs-3g";
      options = [ "rw" "uid=1000" "nofail" "x-systemd.automount" ];
    };
  };
}
