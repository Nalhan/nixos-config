{ pkgs, ... }:
{
  xdg.configFile."niri/config.kdl".source = ../../dotfiles/niri/config.kdl;

  fonts.fontconfig.enable = true;
  programs.kitty = {
    enable = true;
    package = null; # Installed system-wide by the desktop role.
    themeFile = "Catppuccin-Mocha";
    font = {
      package = pkgs.nerd-fonts.jetbrains-mono;
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    shellIntegration.mode = "no-cursor";
    settings = {
      background_opacity = "0.95";
      window_padding_width = 9; # 12 pixels at 96 DPI.
      cursor_shape = "beam";
      cursor_blink_interval = "0.5";
    };
  };

  programs.dank-material-shell = {
    enable = true;
    systemd.enable = true;
  };

  xdg.mimeApps = {
    associations.added = {
      "application/xhtml+xml" = "zen-beta.desktop";
      "text/html" = "zen-beta.desktop";
      "x-scheme-handler/http" = "zen-beta.desktop";
      "x-scheme-handler/https" = "zen-beta.desktop";
    };
    enable = true;
    defaultApplications = {
      "application/xhtml+xml" = "zen-beta.desktop";
      "text/html" = "zen-beta.desktop";
      "x-scheme-handler/http" = "zen-beta.desktop";
      "x-scheme-handler/https" = "zen-beta.desktop";
      "x-scheme-handler/about" = "zen-beta.desktop";
      "x-scheme-handler/unknown" = "zen-beta.desktop";
    };
  };

  home.sessionVariables = {
    TERMINAL = "kitty";
    DEFAULT_BROWSER = "${pkgs.writeShellScriptBin "zen" "exec zen \"$@\""}/bin/zen";
    BROWSER = "zen";
  };

  home.packages = with pkgs; [
    grim
    plexamp
    slurp
  ];
}
