{ pkgs, config, ... }:
{

  isNormalUser = true;

  extraGroups = [
    "libvirtd"
    "networkmanager"
    "wheel"
    "ssh-users"
  ];

  hashedPasswordFile = config.sops.secrets.alec-password.path;

  shell = pkgs.zsh;

  packages = with pkgs; [
    age
    bat
    blueman
    discord
    eza
    fortune
    framework-tool
    gamemode
    home-manager
    htop-vim
    just
    libnotify
    mako
    mpv
    neo-cowsay
    papirus-icon-theme
    passage
    pavucontrol
    prismlauncher
    protontricks
    protonup-ng
    qbittorrent
    qmk
    ripgrep
    signal-desktop
    sops
    system76-keyboard-configurator
    tailscale
    texliveFull
    wl-clipboard
    xdg-desktop-portal-gtk
  ];
}
