{
  isSystemUser = true;
  createHome = false;

  uid = 500;

  group = "heron";

  extraGroups = [
    "ssh-users"
  ];

  openssh.authorizedKeys.keys = [
  ];

  useDefaultShell = true;

}
