# nixdots/modules/fonts.nix
{ config, pkgs, ... }:
  let determination-font = pkgs.callPackage ../fonts/determination { }; in
{
  fonts = {
    fontDir.enable = true;
    packages = with pkgs; [
      noto-fonts
      noto-fonts-color-emoji
      font-awesome
      nerd-fonts.fira-code
      nerd-fonts.iosevka
      nerd-fonts.symbols-only

      liberation_ttf
      inter

      source-han-sans

      determination-font
    ];
  };
}
