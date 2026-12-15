{ ... }:
{
  imports = [ ../../default.nix ];

  # Add personal MacBook specific configuration here
  homebrew = {
    casks = [
      "discord"
      "cursor"
      "orbstack"
      "notion"
      "slack"
    ];
    brews = [
    ];
    masApps = {
      WireGuard = 1451685025;
    };
  };
}
