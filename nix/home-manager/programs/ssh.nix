{ config, ... }:
let
home = config.home.homeDirectory;
in
{
  enable = true;

  enableDefaultConfig = false;

  settings = {
    "github.com" = {
      identitiesOnly = true;
      identityFile = [
        "${home}/.ssh/id_github"
      ];
      addKeysToAgent = "yes";
      hashKnownHosts = true;
      serverAliveInterval = 512;

    };

    "boqueron.hpcf.upr.edu" = {
      port = 22;
      identitiesOnly = true;
      identityFile = [
        "${home}/.ssh/id_boqueron"
      ];
      HostKeyAlgorithms = "=+ssh-rsa";
      ConnectTimeout = "10";
      PasswordAuthentication = "no";
      addKeysToAgent = "yes";
      hashKnownHosts = true;
      serverAliveInterval = 512;

    };

    "heron" = {
      hostName = "cayley.angora-hammerhead.ts.net";
      identitiesOnly = true;
      identityFile = [
        "${home}/.ssh/id_heron"
      ];
      KexAlgorithms = "=+diffie-hellman-group14-sha1";
      HostKeyAlgorithms = "=+ssh-ed25519";
      Ciphers = "=+aes128-cbc";
      ConnectTimeout = "10";
      PasswordAuthentication = "no";
      addKeysToAgent = "yes";
      hashKnownHosts = true;
      serverAliveInterval = 512;
      user = "heron";
    };

    "cayley.angora-hammerhead.ts.net" = {
      port = 16384;
      identitiesOnly = true;
      identityFile = [
        "${home}/.ssh/id_cayley"
      ];
      KexAlgorithms = "=+diffie-hellman-group14-sha1";
      HostKeyAlgorithms = "=+ssh-ed25519";
      Ciphers = "=+aes128-cbc";
      ConnectTimeout = "10";
      PasswordAuthentication = "no";
      addKeysToAgent = "yes";
      hashKnownHosts = true;
      serverAliveInterval = 512;
      user = "alec";
    };

    "weyl.angora-hammerhead.ts.net" = {
      port = 22;
      identitiesOnly = true;
      identityFile = [
        "${home}/.ssh/id_weyl"
      ];
      ConnectTimeout = "10";
      PasswordAuthentication = "no";
      addKeysToAgent = "yes";
      hashKnownHosts = true;
      serverAliveInterval = 512;
    };

    "tartaglia.angora-hammerhead.ts.net" = {
      port = 22;
      identitiesOnly = true;
      identityFile = [
        "${home}/.ssh/id_tartaglia"
      ];
      ConnectTimeout = "10";
      PasswordAuthentication = "no";
      addKeysToAgent = "yes";
      hashKnownHosts = true;
      serverAliveInterval = 512;
    };
  };

}
