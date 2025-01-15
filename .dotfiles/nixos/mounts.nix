{
  boot.supportedFilesystems = [ "ntfs" ];

  fileSystems."/mnt/Z" = {
    device = "/dev/disk/by-partuuid/179b2eee-fbfa-45b2-a794-3cfeeed186c1";
    fsType = "ext4";
    options = [
      "rw"
      "nofail"
      "uid=1000"
      "gid=100"
    ];
  };
  fileSystems."/mnt/E"={
    device = "/dev/disk/by-partuuid/5a7bb894-b3e3-40f7-8526-4ee6554d0588";
    fsType = "ext4";
    options = [
    "rw"
    "nofail"
    "uid=1000"
    "gid=100"
    ];
  };
}
