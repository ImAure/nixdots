# nixdots/modules/hyprland.nix
{ config, pkgs, inputs, ... }: {
  programs.hyprland.enable = true;
  programs.hyprlock.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable       = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  xdg.portal = {
    enable       = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  security.polkit.enable = true;
  systemd.user.services.polkit-gnome-authentication-agent-1 = { # Is there a non GNOME alternative?
    description = "polkit-gnome-authentication-agent-1";
    wantedBy    = [ "graphical-session.target" ]; 
    wants       = [ "graphical-session.target" ]; 
    after       = [ "graphical-session.target" ]; 
    serviceConfig = {
      Type           = "simple";
      ExecStart      = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart        = "on-failure";
      RestartSec     = 1;
      TimeoutStopSec = 10;
    };
  };

  services.greetd = {
    enable = true;
    settings = {
      terminal.vt = 1;
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember-session --cmd start-hyprland";
        user = "greeter";
      };
    };
  };

  environment.systemPackages = with pkgs; [
    mako
    libnotify
    wofi
    waybar

    neovim
    tree-sitter
    clang-tools
    nil
    statix
    vscode-langservers-extracted
    pyright
    ruff
    marksman
    texlab
    lua-language-server
    stylua
    shfmt
    rustc
    cargo
    rust-analyzer
    clippy
    rustfmt

    quickshell

    cava
    wl-clipboard
    wev
    kitty
    yazi
    nautilus
    pwvucontrol
    hypridle
    hyprpaper
    hyprshot
    hyprcursor
    hyprshutdown
    catppuccin-cursors.mochaRosewater
    mpv
    feh
    bluetui
    mesa-demos
    sunsetr
  ];

  programs.nm-applet.enable = true;
}
