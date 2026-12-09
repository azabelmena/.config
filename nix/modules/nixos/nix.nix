{ pkgs, config, ... }:
let
home = config.home-manager.users.alec.home.homeDirectory;
host = config.networking.hostName;
remote-host = "cayley";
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
    trusted-users = [ "heron" ];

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
      hostName = "${remote-host}.angora-hammerhead.ts.net";
      sshUser = "heron";
      sshKey = "${home}/.ssh/id_heron";
      system = "x86_64-linux";
      supportedFeatures = [ "nixos-test" "big-parallel" "kvm" ];
      protocol = "ssh-ng";
      maxJobs = 8;
    }
  ];

}
