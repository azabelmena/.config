{ pkgs, ... }:
{
  enable = true;

  settings = {
    playback.gapless = true;
    appearance.theme = "gruvbox/dark";
    local_folders = [
      "~/Audio/Music"
    ];
  };
}
