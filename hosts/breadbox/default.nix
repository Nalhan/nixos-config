{ inputs, pkgs, ... }:
let
  t3 = inputs.t3code.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [
    ./hardware.nix
    ./storage.nix
    ../../modules/roles/desktop/swap.nix
    ../../modules/core
    ../../modules/roles/cli.nix
    ../../modules/roles/desktop
    ../../modules/hardware/nvidia.nix
    ../../users/bread.nix
  ];

  # Electron registers its unpacked binary, which bypasses the NixOS launcher.
  home-manager.users.bread.xdg.mimeApps.defaultApplications."x-scheme-handler/t3code" =
    "t3code.desktop";

  home-manager.users.bread.home.packages = with pkgs; [
    t3.desktop
    t3.cli
    codex
    antigravity-cli
  ];

  networking = {
    hostName = "breadbox";
    networkmanager.enable = true;
  };
}
