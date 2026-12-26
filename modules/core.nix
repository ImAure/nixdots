# nixdots/modules/core.nix
{ config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    neovim
    bat
    man-db
    man-pages
    zip
    trashy

    tree
    fzf
    fd
    ripgrep
    fastfetch
    dust
    tldr

    git
    github-cli
    lazygit

    nh
  ];

  programs = {
    fish.enable = true;
    nix-ld.enable = true;
  };

  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ];
        settings = {
          global = { overload_tap_timeout = 200; };
          main = {
            esc = "capslock";
            capslock = "esc";
          };
        };
      };
    };
  };
}
