{
  isSystemUser = true;
  createHome = false;

  uid = 500;

  group = "heron";

  extraGroups = [
    "ssh-users"
  ];

  openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINIMvl0cCja7bobyCwcaCP42aTzLONKxDBvN3zuMEkKX alec@cayley"
  ];

  useDefaultShell = true;

}
