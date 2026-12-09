{ pkgs, config, ... }:
{

  mutableUsers = false;

  groups = {
    ssh-users = {};
    heron = {};
  };

  users = {
    alec = ( import ./alec.nix { inherit pkgs config; } );
    heron = ( import ./heron.nix );
  };
}
