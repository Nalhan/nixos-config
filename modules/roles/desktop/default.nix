{ inputs, pkgs, ... }:
{
  imports = [
    ./niri.nix
    ./audio.nix
  ];

  home-manager = {
    sharedModules = [ inputs.dms.homeModules.dank-material-shell ];
    users.bread.imports = [
      ../../../home/profiles/desktop.nix
    ];
  };

  environment.systemPackages = with pkgs; [
    _1password-cli
    kdePackages.dolphin
    kitty
    signal-desktop
    vesktop
    wl-clipboard
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  environment.etc."1password/custom_allowed_browsers" = {
    text = ''
      zen
      zen-beta
      .zen-wrapped
      .zen-wrapped-beta
    '';
    mode = "0644";
  };

  services.gnome.gcr-ssh-agent.enable = false;
  environment.sessionVariables.SSH_AUTH_SOCK = "$HOME/.1password/agent.sock";

  programs = {
    _1password.enable = true;
    _1password-gui = {
      enable = true;
      polkitPolicyOwners = [ "bread" ];
    };

    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
  };

  services.udisks2.enable = true;

  users.users.bread.extraGroups = [
    "audio"
    "networkmanager"
  ];
}
