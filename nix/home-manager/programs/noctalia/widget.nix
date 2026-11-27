{
  active_window = {
    min_length = 80;
    max_length = 260;
    icon_size = 14;
    title_scroll = "always";
    display = "icon_and_text";
    show_empty_label = false;
  };

  audio_visualizer = {
    bands = 128;
    color_1 = "primary";
    color_2 = "secondary";
    show_when_idle = true;
    width = 400;
  };

  screenshot = {
    glyph = "camera";

    actions = {
      left = "screenshot-window";
      middle = "screenshot-fullscreen";
    };
  };
  clock = {
    format = "{:%H:%M:%S}";
  };
  nixOS_logo = {
    type = "custom_button";
    color = "primary";
    glyph = "";
    icon_color = "primary";
    label = "";
  };
  cpu= {
    type = "sysmon";
    stat = "cpu_usage";
  };
  gpu = {
    type = "sysmon";
    stat = "gpu_usage";
  };
  ram = {
    type = "sysmon";
    stat = "ram_used";
  };
  cpu_temp = {
    type = "sysmon";
    stat = "cpu_temp";
  };
  gpu_temp = {
    type = "sysmon";
    stat = "gpu_temp";
  };

  disk0 = {
    type = "sysmon";
    glyph = "device-floppy";
    stat = "disk_used_pct";
    path = "/";
  };
  disk1 = {
    type = "sysmon";
    glyph = "disc";
    stat = "disk_used_pct";
    path = "/home/alec/Audio";
  };
  disk2 = {
    type = "sysmon";
    glyph = "player-track-next";
    stat = "disk_used_pct";
    path = "/home/alec/Video";
  };
  disk3 = {
    type = "sysmon";
    glyph = "brand-steam";
    stat = "disk_used_pct";
    path = "/home/alec/Games";
  };
  disk4 = {
    type = "sysmon";
    glyph = "database";
    stat = "disk_used_pct";
    path = "/home/alec/storage";
  };

  net_up = {
    type = "sysmon";
    stat = "net_tx";
  };
  net_down = {
    type = "sysmon";
    stat = "net_rx";
  };

  battery = {
    type = "battery";
    device = "BAT1";
  };
}
