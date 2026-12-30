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
    discord
    eza
    fortune
    framework-tool
    home-manager
    htop-vim
    inkscape-with-extensions
    just
    mpv
    neo-cowsay
    nvtop
    obs-studio
    passage
    prismlauncher
    proton-authenticator
    protontricks
    protonup-ng
    qbittorrent
    qmk
    ripgrep
    signal-desktop
    sops
    system76-keyboard-configurator
    texliveFull
    typst
    virt-manager
  ];
}
