{ pkgs, config, ... }:
let
home = config.home-manager.users.alec.home.homeDirectory;
host = config.networking.hostName;
in
{
  package = pkgs.nixVersions.stable;
  settings = {
    auto-optimise-store = true;
    cores = 8;
    max-jobs = 8;
    require-sigs = true;
    sandbox = true;
    experimental-features = ["nix-command" "flakes"];
    allowed-users = [ "@wheel" ];

    system-features = [
      "kvm"
      "big-parallel"
      "benchmark"
      "nixos-test"
    ];

    builders-use-substitutes = true;
  };

  nixPath = [
    "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs"
    "nixos-config=${home}/.config/nix/hosts/${host}/configuration.nix"
  ];

  distributedBuilds = true;
  buildMachines = [
    {
      hostName = "cayley.angora-hammerhead.ts.net";
      system = "x86_64-linux";
      protocol = "ssh-ng";
      maxJobs = 3;
      supportedFeatures = [ "nixos-test" "benchmark" "big-parallel" "kvm" ];
    }
  ];
}
