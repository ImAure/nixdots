# nixdots/modules/environment.nix
{ ... }:
{
  environment.sessionVariables = {
    # basic XDG variables
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_DATA_HOME   = "$HOME/.local/share";
    XDG_STATE_HOME  = "$HOME/.local/.cache";
    XDG_CACHE_HOME  = "$HOME/.cache";

  };

}

