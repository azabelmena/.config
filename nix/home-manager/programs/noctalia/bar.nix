{
  order = [ "side_left" "side_right" "top" "bottom" ];

  side_left = {
    enabled = true;
    position = "left";
    start = [];
    center = [];
    end = [];
    margin_edge = 0;
    margin_ends = 0;
    radius = 0;
    thickness = 10;
  };

  side_right = {
    enabled = true;
    position = "right";
    start = [];
    center = [];
    end = [];
    margin_edge = 0;
    margin_ends = 0;
    radius = 0;
    thickness = 10;
  };

  top = {
    enabled = true;
    position = "top";

    start = [
      "nixOS_logo" "workspaces" "active_window"
    ];
    center = [
      "clock"
    ];
    end = [
      "screenshot"
        "caffeine" "notifications" "clipboard" "network"
        "bluetooth" "volume" "brightness"
        "battery" "session"
    ];
    margin_edge = 0;
    margin_ends = 0;
    radius = 0;
    radius_bottom_left = 80;
    radius_bottom_right = 80;
    concave_edge_corners = true;
    scale = 1.25;
    thickness = 25;
    widget_spacing = 10;
  };

  bottom = {
    enabled = true;
    position = "bottom";

    monitor = {
      "HDMI-A-1" = {
        match = "HDMI-A-1";
        start = [
          "cpu" "ram" "cpu_temp"
            "disk0" "disk1" "disk2" "disk3"
        ];
        center = [ "audio_visualizer" ];
        end = [ "net_up" "net_down" ];
      };
      "eDP-1" = {
        match = "eDP-1";
        start = [
          "cpu" "ram" "cpu_temp"
            "disk0" "disk4"
        ];
        center = [ "audio_visualizer" ];
        end = [ "net_up" "net_down" ];
      };
    };

    margin_edge = 0;
    margin_ends = 0;
    radius = 0;
    radius_top_left = 80;
    radius_top_right = 80;
    concave_edge_corners = true;
    scale = 1.25;
    thickness = 25;
    widget_spacing = 10;
  };
}
