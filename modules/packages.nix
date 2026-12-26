# nixdots/modules/packages.nix
{ config, pkgs, inputs, ... }: {

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  security.polkit.enable = true;
  systemd.user.services.polkit-gnome-authentication-agent-1 = { # Is there a non GNOME alternative?
    description = "polkit-gnome-authentication-agent-1";
    wantedBy    = [ "graphical-session.target" ]; 
    wants       = [ "graphical-session.target" ]; 
    after       = [ "graphical-session.target" ]; 
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };

  fonts.packages = with pkgs; [
    noto-fonts-color-emoji
    font-awesome
    nerd-fonts.fira-code
    nerd-fonts.iosevka
    source-han-sans
  ];

  environment.systemPackages = with pkgs; [
    # Hyprland/Wayland tools
    mako
    libnotify
    wofi
    waybar
    cava
    wl-clipboard
    wev

    yazi
    nautilus

    hypridle
    hyprpaper
    hyprshot
    hyprcursor
    catppuccin-cursors.mochaRosewater

    discord
    spotify
    mpv
    feh
    sioyek
    github-cli
    firefox
    inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
    # wireguard-tools
    # protonvpn-gui

    # CLI and TUI
    nh
    lazygit
    pandoc
    fd
    fzf
    bat
    btop
    bluetui
    fastfetch
    dust
    tree
    tldr
    trashy
    man-db
    man-pages
    zip
    mesa-demos
    wiki-tui

    # Productivity
    darktable
    gimp
    siril
    krita
    (texliveMedium.withPackages ( ps: with ps; [
      collection-mathscience
      collection-latexextra
      memoir
      texdoc
    ]))

    # LOL
    cmatrix
    cowsay
    sl
    remind
    dotacat
  ];

  programs.steam.enable = true;
  programs.gamescope.enable = true;


}
