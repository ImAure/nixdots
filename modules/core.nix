# nixdots/modules/core.nix
{ config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    neovim
    bat
    man-db
    man-pages
    zip
    unzip
    gcc
    trashy

    tree
    fzf
    fd
    ripgrep
    fastfetch
    dust
    btop
    tldr

    git
    github-cli
    lazygit

    wiki-tui


    nh

    # LOL
    cmatrix
    cowsay
    sl
    remind
    dotacat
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
