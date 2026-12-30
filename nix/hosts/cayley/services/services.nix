{ pkgs, ... }:
{
  acpid = ( import ../../../modules/nixos/services/acpid.nix );

  avahi = ( import ../../../modules/nixos/services/avahi.nix );

  displayManager.noctalia-greeter = ( import ../../../modules/nixos/noctalia-greeter.nix { inherit pkgs; } );

  gvfs.enable = true;

  jellyfin = ( import ./jellyfin.nix { inherit pkgs; } );

  logind = ( import ../../../modules/nixos/services/logind.nix );

  navidrome = ( import ./navidrome.nix { inherit pkgs; } );

  openssh = ( import ./ssh.nix );

  pipewire = ( import ../../../modules/nixos/services/pipewire.nix );

  printing = ( import ../../../modules/nixos/services/printing.nix );

  tailscale = ( import ../../../modules/nixos/services/tailscale.nix { inherit pkgs; } );

  xserver = ( import ./xserver.nix );
}
