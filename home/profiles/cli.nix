{ pkgs, ... }:
{
  programs = {
    eza = {
      enable = true;
      enableFishIntegration = true;
    };

    git = {
      enable = true;
      settings.user = {
        name = "Nathan Park";
        email = "nalhan.park@gmail.com";
      };
    };

    gh.enable = true;

    neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      withRuby = false;
      withPython3 = false;
    };

    fish = {
      enable = true;
      interactiveShellInit = ''
        fish_config theme choose catppuccin-mocha --color-theme=dark
      '';
      shellAliases = {
        ls = "eza -al";
        rebuild = "sudo nixos-rebuild switch --flake ~/src/nixos-config#(hostname)";
      };
    };

    starship = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        format = "$username$hostname$directory$git_branch$git_status$nix_shell$line_break$character";
        directory.style = "bold blue";
        git_branch.style = "bold magenta";
        git_status.style = "bold yellow";
        nix_shell.style = "bold cyan";
      };
    };
  };

  # Symlink dotfiles/nvim to ~/.config/nvim so your Lua configuration
  # can be edited live or managed as a submodule for non-Nix hosts.
  xdg.configFile."nvim".source = ../../dotfiles/nvim;

  home.sessionPath = [
    "$HOME/.npm-global/bin"
    "$HOME/.local/bin"
  ];

  home.packages = with pkgs; [
    nixd
    nixfmt
    nodejs
  ];
}
