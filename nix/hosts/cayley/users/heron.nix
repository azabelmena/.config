{
  isSystemUser = true;
  createHome = false;

  uid = 500;

  group = "heron";

  extraGroups = [
    "ssh-users"
  ];

  openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPf4gnuByUSFEdKdJuqnWEPsG5YLu4VQiriD0Lawrlge alec@sophie"
  ];

  useDefaultShell = true;

}
