{ pkgs, config, ... }:
{

  mutableUsers = false;

  groups = {
    ssh-users = {};
    heron = { gid = 500; };
  };

  users = {
    alec = ( import ./alec.nix { inherit pkgs config; } );
    heron = ( import ./heron.nix );
  };
}
