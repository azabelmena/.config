{ pkgs, ... }:
let

avatar = pkgs.fetchurl {
  url = "https://github.com/azabelmena/Wallpapers/blob/main/gruvbox/cat-10-e1573844975155.jpg?raw=true";
  hash = "sha256-nXJSDjjKfcDNio8c/PB2767swiGHzK/mlurmr6J6tHI=";
};

in
{
  clipboard_history_max_entries = 20;
  polkit_agent = true;
  password_style = "random";
  screen_time_enabled = true;
  settings_show_advanced = true;
  time_format = "%H:%M:%S";
  date_format = "%d.%m.%Y";

  screenshot = {
    save_to_file = true;
    directory = "~/Pictures/Screenshots/";
    format = "png";
    freeze_screen = true;
    show_cursor = false;
    annotate = true;
  };

  avatar_path = "${avatar}";

  panel = {
    clipboard_placement = "attached";

    control_center_placement = "floating";
    control_center_position = "center";
  };

  session = {
    actions = [
    {
      action = "lock";
      enabled = true;
      variant = "default";
    }
    {
      action = "lock_and_suspend";
      enabled = true;
      variant = "default";
    }
    {
      action = "logout";
      enabled = true;
      variant = "default";
    }
    {
      action = "reboot";
      enabled = true;
      variant = "default";
    }
    {
      action = "shutdown";
      enabled = true;
      variant = "destructive";
    }
    ];
  };
}
