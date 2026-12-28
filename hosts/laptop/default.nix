# nixdots/hosts/laptop/default.nix
{ config, pkgs, ... }: {
  imports = [
    ./hardware-configuration.nix # auto hardware scan
  ];

  networking.hostName = "laptop";
  # system.stateVersion = ...; # copy from /etc/nixos/configuration.nix

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  services.tlp.enable = true;
  environment.systemPackages = with pkgs; [
    brightnessctl
  ];
}
