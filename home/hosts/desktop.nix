# nixdots/home/hosts/desktop.nix
{ config, user, ... }:
let
  dots = config.hjem.users.${user}.impure.dotsDir;
in
{
  hjem.users.${user}.xdg.config.files = {
    "hypr/hypridle.conf".source          = dots + "/hypr/hypridle-desktop.conf";
    "hypr/hyprlock.conf".source          = dots + "/hypr/hyprlock-desktop.conf";
    "hypr/modules/environment.lua".source = dots + "/hypr/modules/environment-desktop.lua";
    "hypr/modules/monitors.lua".source    = dots + "/hypr/modules/monitors-desktop.lua";
  };
}
