# nixdots/modules/apps.nix
{ config, pkgs, inputs, ... }: {
  environment.systemPackages = with pkgs; [
    firefox
    inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
    protonmail-desktop # looks like this costs money, remove from jan 10
    proton-vpn

    discord
    # inputs.sable-next.packages."${pkgs.stdenv.hostPlatform.system}".sable-desktop
    sable-desktop

    spotify

    sioyek
    pandoc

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
  ];

  nixpkgs.overlays = [
    (final: prev: {
      proton-vpn = prev.proton-vpn.overrideAttrs (old: {
        dontCheckPythonMetadata  =  true ;
        pythonMetadataCheckPhase = "true";
      });
    })
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.steam.enable     = true;
  programs.gamescope.enable = true;
  programs.ente-auth.enable = true;
}
