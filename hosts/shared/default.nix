# shared config: for things that should be both on all systems sharing this OS config

{ inputs, ... }: {
  imports = [
    ./default_user.nix
    ../../system
    ../../hjem
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables =true;
    };
  };

  time.timeZone = "Europe/Rome";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "it_IT.UTF-8";
    LC_IDENTIFICATION = "it_IT.UTF-8";
# others
  };

  hardware.bluetooth.enable = true;

  security.rtkit.enable = true;

  service.pipewire = {
    enable            = true;
    alsa.enable       = true;
    alsa.support32bit = true;
    jack.enable       = true;
    audio.enable      = true;
    pulse.enable      = true;
    pipewire.enable   = true;
  };

  programs.fish.enable = true;
  
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  nixpkgs.config.allowUnfree = true;
  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];
    registry.t = {
      flake = inputs.self
    };k
  };
}
