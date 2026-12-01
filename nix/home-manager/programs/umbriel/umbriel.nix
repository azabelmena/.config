{ pkgs, ... }:
{
  enable = true;

  settings = {

    general = {
      autostart = [
        "noctalia"
      ];

      nvidia_sync_workaround = true;

      show_cheatsheet = false;
    };

    layout = {
      mode = "scrolling";
      gap = 5;
      extent_presets = [ 0.5 1 ];

      scrolling = {
        default_extent_fraction = 0.5;
        center_underfull_strip = true;
      };
    };

    appearance = {
      prefer_no_csd = true;
      border_width = 1;
    };

    input = ( import ./input.nix );

    output = ( import ./output.nix );

    keybinds = ( import ./keybinds.nix );
  };

}
