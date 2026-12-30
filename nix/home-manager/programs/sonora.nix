{ pkgs, ... }:
{
  enable = true;

  settings = {
    playback.gapless = true;
    appearance.theme = "gruvbox/dark";
    library.folders = [
      "~/Audio/Music"
    ];
  };
}
