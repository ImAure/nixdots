{ config, pkgs, inputs, ... }:

{
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  security.polkit.enable = true;
  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome-authentication-agent-1";
    wantedBy    = [ "graphical-session.target" ]; 
    wants       = [ "graphical-session.target" ]; 
    after       = [ "graphical-session.target" ]; 
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestarSec = 1;
      TimeoutStopSec = 10;
    };
  };

  # # THIS IS ALREADY IN THE OTHER FILE
  # networking.networkmanager = {
  #   enable = true;
  #   plugins = [ pkgs.networkmanager-openvpn ];
  # };
  #
  # services.udisk2.enable = true;
  # services.gvfs.enable = true;
  # services.keyd.enable = true;

  environment.systemPackages = with pkgs; [
    polkit_gnome
    mako
    libnotify
    wofi
    waybar
    cava
    wl-clipboard

    yazi
    nautilus

    hypridle
    hyprpaper
    hyprshot
    hyprcursor
    catppuccin-cursors.mochaRosewater
    wev

    firefox
    discord
    steam
    spotify
    mpv
    feh
    sioyek
    github-cli

    bluetui

    nh
    lazygit
    pandoc
    fd
    fzf
    bat
    btop
    fastfetch
    dust
    tree
    tldr
    trashy
    man-db
    man-pages

    zip
    mesa-demos

    gimp
    darktable
    siril
    krita

    (texliveMedium.withPackages ( ps: with ps; [
      collection-mathscience
      collection-latexextra
      memoir
      texdoc
    ]))

    cmatrix
    cowsay
    sl
    remind
    wiki-tui

    inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
    # inputs.sable-next.packages."${pkgs.stdenv.hostPlatform.system}".sable-desktop
  ];

  programs.steam.enable = true;
  programs.gamescope.enable = true;
  programs.coolercontrol.enable = true;
  programs.nix-ld.enable = true;

  fonts.packages = with pkgs; [
    noto-fonts-color-emoji
    font-awesome
    fira-code
    nerd-fonts.fira-code
    nerd-fonts.iosevka
    source-han-sans
  ];
}
