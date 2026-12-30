# nixdots/home/common.nix
{ config, user, ... }:
let
  dots = config.hjem.users.${user}.impure.dotsDir;
in
{
  hjem.users.${user}.xdg.config.files = {
    "cava".source      = dots + "/cava";
    "fastfetch".source = dots + "/fastfetch";
    "kitty".source     = dots + "/kitty";
    "themes".source    = dots + "/themes";
    "waybar".source    = dots + "/waybar";
    "wofi".source      = dots + "/wofi";

    "fish/config.fish".source = dots + "/fish/config.fish";
    "fish/conf.d".source      = dots + "/fish/conf.d";
    "fish/functions".source   = dots + "/fish/functions";
    "fish/themes".source      = dots + "/fish/themes";
    "fish/fish_variables" = {
      type = "copy";
      clobber = false;
      source = dots + "/fish/fish_variables";
    };

    "nvim/init.lua".source     = dots + "/nvim/init.lua";
    "nvim/lazyvim.json".source = dots + "/nvim/lazyvim.json";
    "nvim/stylua.toml".source  = dots + "/nvim/stylua.toml";
    "nvim/lua".source          = dots + "/nvim/lua";
    "nvim/lazy-lock.json" = {
      type = "copy";
      clobber = false;
      source = dots + "/nvim/lazy-lock.json";
    };

    "hypr/hyprland.lua".source   = dots + "/hypr/hyprland.lua";
    "hypr/hyprpaper.conf".source = dots + "/hypr/hyprpaper.conf";
    "hypr/wallpaper.conf".source = dots + "/hypr/wallpaper.conf";

    "hypr/modules/animations.lua".source  = dots + "/hypr/modules/animations.lua";
    "hypr/modules/autostart.lua".source   = dots + "/hypr/modules/autostart.lua";
    "hypr/modules/bindings.lua".source    = dots + "/hypr/modules/bindings.lua";
    "hypr/modules/binds.lua".source       = dots + "/hypr/modules/binds.lua";
    "hypr/modules/helpers.lua".source     = dots + "/hypr/modules/helpers.lua";
    "hypr/modules/input.lua".source       = dots + "/hypr/modules/input.lua";
    "hypr/modules/old-binds.lua".source   = dots + "/hypr/modules/old-binds.lua";
    "hypr/modules/options.lua".source     = dots + "/hypr/modules/options.lua";
    "hypr/modules/peripherals.lua".source = dots + "/hypr/modules/peripherals.lua";
    "hypr/modules/plugins.lua".source     = dots + "/hypr/modules/plugins.lua";
    "hypr/modules/rules.lua".source       = dots + "/hypr/modules/rules.lua";
  };
}



