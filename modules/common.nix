# nixdots/modules/common.nix
{ config, pkgs, inputs, ... }: {
  imports = [ ./packages.nix ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ]; # MOVE TO COMMON
  nixpkgs.config.allowUnfree = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."aurelio" = {
    isNormalUser = true;
    description = "Aurelio Pappalardo";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # Internet
  networking = {
    networkmanager.enable = true;
    firewall.checkReversePath = false;
    # Configure network proxy if necessary networking.proxy.default = "http://user:password@proxy:port/"; networking.proxy.noProxy = 
    # "127.0.0.1,localhost,internal.domain";
  };

  zramSwap.enable = true;

  # timezone & internazionalization
  time.timeZone = "Europe/Rome";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "it_IT.UTF-8";
    LC_IDENTIFICATION = "it_IT.UTF-8";
    LC_MEASUREMENT = "it_IT.UTF-8";
    LC_MONETARY = "it_IT.UTF-8";
    LC_NAME = "it_IT.UTF-8";
    LC_NUMERIC = "it_IT.UTF-8";
    LC_PAPER = "it_IT.UTF-8";
    LC_TELEPHONE = "it_IT.UTF-8";
    LC_TIME = "it_IT.UTF-8";
  };

  console.keyMap = "us";

  services.udisks2.enable = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "alt-intl";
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
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  environment.systemPackages = with pkgs; [
    kitty
    neovim
    git
    pwvucontrol
  ];

  programs.nm-applet.enable = true;
  programs.hyprland.enable = true; # THESE GO TO COMMON
  programs.hyprlock.enable = true;
  programs.fish.enable = true;
  programs.nix-ld.enable = true;

  security.rtkit.enable = true;
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
