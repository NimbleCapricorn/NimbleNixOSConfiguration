{
  boot.supportedFilesystems = [ "ntfs" ];

  fileSystems."/mnt/E" = {
    device = "/dev/disk/by-partuuid/e3474d88-52b0-4cad-9b8a-d59aec64c866";
    fsType = "ntfs-3g";
    options = [
      "rw"
      "nofail"
      "uid=1000"
      "gid=100"
    ];
  };
}
