{ pkgs, ... }:
{
  enable = true;

  settings = {
    browser = {
      view_mode = "grid";
      show_hidden = false;

      color_scheme = "auto";
    };
  };
}
