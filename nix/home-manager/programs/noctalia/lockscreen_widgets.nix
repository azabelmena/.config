{
  enabled = true;

  widget_order = [
    "clock@HDMI-A-1"
    "clock@eDP-1"

    "date@HDMI-A-1"
    "date@eDP-1"

    "day@HDMI-A-1"
    "day@eDP-1"

    "login-box@HDMI-A-1"
    "login-box@eDP-1"
  ];

  widget = {
    "login-box@HDMI-A-1" = {
      box_height = 82.0;
      box_width = 810.0;
      cx = 853.5;
      cy = 908.5;
      output = "HDMI-A-1";
      rotation = 0.0;
      type = "login_box";

      settings = {
        background_opacity = 0.0;
        center_password_text = true;
        layout = "regular";
        show_caps_lock = false;
        show_keyboard_layout = false;
        show_login_button = false;
        show_media = false;
        show_media_controls = true;
        show_password_reveal = false;
        show_session_buttons = false;
        show_unlock_hint = true;
        show_weather = false;
      };
    };

    "clock@HDMI-A-1" = {
      box_height = 0.0;
      box_width = 0.0;
      cx = 960.0;
      cy = 480.25;
      output = "HDMI-A-1";
      placement_height = 1080.0;
      placement_width = 1920.0;
      rotation = 0.0;
      type = "clock";

      settings = {
        background_opacity = 0.0;
        format = "{:%H:%M:%S}";
        shadow = true;
      };
    };
    "day@HDMI-A-1" = {
      box_height = 64.0;
      box_width = 96.0;
      cx = 960.0;
      cy = 572.0;
      output = "HDMI-A-1";
      placement_height = 1080.0;
      placement_width = 1920.0;
      rotation = 0.0;
      type = "clock";

      settings = {
        background_opacity = 0.0;
        format = "{:%A}";
        shadow = true;
      };
    };
    "date@HDMI-A-1" = {
      box_height = 0.0;
      box_width = 0.0;
      cx = 960.0;
      cy = 631.75;
      output = "HDMI-A-1" ;
      placement_height = 1080.0;
      placement_width = 1920.0;
      rotation = 0.0;
      type = "clock";

      settings = {
        background_opacity = 0.0;
        format = "{:%d %B %Y}";
        shadow = true;
      };
    };

    "login-box@eDP-1" = {
      box_height = 82.0;
      box_width = 810.0;
      cx = 874.5;
      cy = 958.1;
      output = "eDP-1";
      rotation = 0.0;
      type = "login_box";

      settings = {
        background_opacity = 0.0;
        center_password_text = true;
        layout = "regular";
        show_caps_lock = false;
        show_keyboard_layout = false;
        show_login_button = false;
        show_media = false;
        show_media_controls = true;
        show_password_reveal = false;
        show_session_buttons = false;
        show_unlock_hint = true;
        show_weather = false;
      };
    };

    "clock@eDP-1" = {
      box_height = 0.0;
      box_width = 0.0;
      cx = 853.5;
      cy = 485.5;
      output = "eDP-1";
      placement_height = 1066.0;
      placement_width = 1706.0;
      rotation = 0.0;
      type = "clock";

      settings = {
        background_opacity = 0.0;
        format = "{:%H:%M:%S}";
        shadow = true;
      };
    };

    "day@eDP-1" = {
      box_height = 64.0;
      box_width = 96.0;
      cx = 853.5;
      cy = 534.73;
      output = "eDP-1";
      placement_height = 1066.0;
      placement_width = 1706.0;
      rotation = 0.0;
      type = "clock";

      settings = {
        background_opacity = 0.0;
        format = "{:%A}";
        shadow = true;
      };
    };

    "date@eDP-1" = {
      box_height = 0.0;
      box_width = 0.0;
      cx = 853.5;
      cy = 581.5;
      output = "eDP-1" ;
      placement_height = 1066.0;
      placement_width = 1706.0;
      rotation = 0.0;
      type = "clock";

      settings = {
        background_opacity = 0.0;
        format = "{:%d %B %Y}";
        shadow = true;
      };
    };
  };
}
