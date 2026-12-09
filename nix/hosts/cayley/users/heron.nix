{
  isSystemUser = true;
  createHome = false;

  uid = 500;

  group = "heron";

  extraGroups = [
    "ssh-users"
  ];

  openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICCympY2+MVfeu9yOUqzbC5ywbRrAO9cNWXaMArjoz3p alec@cayley"
  ];

  useDefaultShell = true;

}
