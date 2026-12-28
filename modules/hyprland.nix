{ config, pkgs, inputs, ... }: {
  programs.hyprland.enable = true;
  programs.hyprlock.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  environment.systemPackages = with pkgs; [
    mako
    libnotify
    wofi
    waybar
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
    btop
    bluetui
    mesa-demos
    wiki-tui
  ];

  programs.nm-applet.enable = true;
}
