{ pkgs, ... }:
let

background = pkgs.fetchurl {
  url = "https://github.com/azabelmena/Wallpapers/blob/main/gruvbox/gruvbox-mountain-village.png?raw=true";
  hash = "sha256-JNzIzoF6JWSofgIpgs47tj7GUl8sCJrwLmd91EGc0Po=";
};

lock = pkgs.fetchurl {
  url = "https://github.com/azabelmena/Wallpapers/blob/main/gruvbox/gruvbox-dark-lockscreen-scalable.png?raw=true";
  hash = "sha256-05u9+1/Vq8e7MfW8IhZJtBs6SWoQMZpjW7lcJ40+0qE=";
};

in
{
  enable = true;

  settings = {

    theme = {
      mode = "dark";
      source = "builtin";
      builtin = "Gruvbox";
    };

    shell = ( import ./shell.nix { inherit pkgs; } );

    control_center = {
      sidebar = "full";
      sidebar_section = "full";
      width = 1200;
    };


    wallpaper = {
      enabled = true;
      fill_mode = "center";
      default = {
        path = "${background}";
      };
    };

    backdrop = {
      enabled = false;
      blur_intensity = 0.5;
    };

    lockscreen = {
      enabled = true;
      lock_before_suspend = true;
      grace_period = 0;
      fingerprint = true;
      allow_empty_password = false;
      blurred_desktop = false;
      blur_intensity = 0.5;
      tint_intensity = 0;
      wallpaper = "${lock}";
      transition = [ "crt" ];
    };

    lockscreen_widgets = ( import ./lockscreen_widgets.nix );

    notification = {
      enable_daemon = true;
      show_app_name = true;
      show_actions = true;
      layer = "top";
      scale = 1;
      background_opacity = 1;
      offset_x = 20;
      offset_y = 8;

      filter.rythmbox = {
        enabled = true;
        match = "rythmbox";
        show_toast = true;
        play_sound = true;
        allowed_urgencies = [
          "normal"
            "critical"
        ];
      };
    };

    osd = {
      position = "top_right";
      scale = 1;
      background_opacity = 1;
      offset_x = 20;
      offset_y = 8;

      kinds = {
        volume = true;
        volume_output = true;
        volume_input = true;
        brightness = true;
        wifi = true;
        bluetooth = true;
        caffeine = true;
        nightlight = true;
        dnd = true;
      };
    };

    system = {
      monitor = {
        enabled = true;
        cpu_poll_seconds = 2.0;
        gpu_poll_seconds = 2.0;
        memory_poll_seconds = 2.0;
        network_poll_seconds = 3.0;
        disk_poll_seconds = 60.0;
      };
    };

    calendar = {
      enabled = true;
    };

    location = {
      auto_locate = false;
      address = "Carolina, PR";
      longitude = 18.3814441;
      latitude = 65.9560489;
    };

    nightlight = {
      enabled = true;
      force = false;

      temperature_day = 6500;
      temperature_night = 4000;
    };

    weather = {
      enabled = true;
      refresh_minutes = 30;
      unit = "metric";
      effects = true;

    };

    audio = {
      enable_overdrive = false;
    };

    idle = {
      pre_action_fade_seconds = 0;

      behavior = {
        lock = {
          enabled = true;
          timeout = 300;
          action = "lock";
        };
        screen-off = {
          enabled = true;
          timeout = 360;
          action = "screen_off";
        };
      };
    };

    bar = ( import ./bar.nix );

    widget =  ( import ./widget.nix);

    plugins = {
      enabled = [
        "noctalia/screen_recorder"
        "noctalia/timer"
        "noctalia/translator"
      ];
    };

  };
}
