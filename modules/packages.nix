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


  environment.systemPackages = with pkgs; [
    # Hyprland/Wayland tools



    # LOL
    cmatrix
    cowsay
    sl
    remind
    dotacat
  ];



}
