{ inputs, pkgs, ... }:
{
  users.defaultUserShell = pkgs.fish;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit inputs;
    };
    users.bread.imports = [
      ../../home
    ];
  };

  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
    fish.enable = true;
  };

  environment.systemPackages = with pkgs; [
    bat
    bottom
    eza
    fd
    fzf
    htop
    jq
    neovim
    nnn
    ripgrep
    tmux
    tree
    unzip
    wget
  ] ++ [ inputs.home-manager.packages.${pkgs.stdenv.hostPlatform.system}.home-manager ];
}
