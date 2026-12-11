{ pkgs, config, lib, ... }:
{

  home-manager.enable = true;

  bash = ( import ../../programs/bash.nix { inherit pkgs config; } );
  beets = ( import ../../programs/beets.nix { inherit pkgs; } );
  btop = ( import ../../programs/btop.nix { inherit pkgs; } );
  fastfetch = ( import ../../programs/fastfetch.nix );
  foot = (import ../../programs/foot.nix { inherit pkgs lib; });
  git = ( import ../../programs/git.nix { inherit pkgs; } );
  luciole = ( import ../../programs/luciole/luciole.nix { inherit pkgs; } );
  nixvim = ( import ../../programs/nvim.nix/nvim.nix { inherit pkgs config; } );
  noctalia = ( import ../../programs/noctalia/noctalia.nix { inherit pkgs; } );
  qutebrowser = (import ../../programs/qutebrowser.nix/qutebrowser.nix { inherit pkgs config; });
  sonora = ( import ../../programs/sonora.nix { inherit pkgs; } );
  ssh = ( import ../../programs/ssh.nix { inherit config; } );
  starship = ( import ../../programs/starship.nix { inherit pkgs config; });
  tmux = (import ../../programs/tmux.nix { inherit pkgs; });
  umbriel = (import ../../programs/umbriel/umbriel.nix { inherit pkgs; });
  vifm = (import ../../programs/vifm.nix { inherit pkgs; });
  zathura = (import ../../programs/zathura.nix { inherit pkgs config; });
  zsh = (import ../../programs/zsh.nix { inherit pkgs config; });
}
