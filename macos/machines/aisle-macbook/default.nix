{ config, pkgs, ... }:
{
  imports = [ ../../default.nix ];

  environment.variables = {
    AWS_PROFILE = "aisle-playground";
    AWS_REGION = "eu-west-1";
  };

  environment.systemPackages = with pkgs; [
    claude-code
  ];

  # Install AISLE specific packages via homebrew
  homebrew = {
    # Notion and Slack are installed as root-managed apps outside Homebrew.
    casks = [
      "cursor"
      "orbstack"
      "gcloud-cli"
      "linear"
    ];
    brews = [
      "dbmate"
      "awscli"
      "postgresql@17"
      "gemini-cli"
      "libpq"
      "chainguard-dev/tap/chainctl"
      "helm"
      "skaffold"
      "k9s"
      "kubectl"
    ];
    taps = [
      "chainguard-dev/tap"
    ];
  };
}
