{ ... }:
{
  home.username = "adam";
  home.homeDirectory = "/Users/adam";

  # Keep this in sync with your current Home-Manager version.
  home.stateVersion = "23.11";

  # Expose Aerospace config into ~/.config/aerospace.
  xdg.configFile."aerospace/aerospace.toml".source = ./configs/aerospace/aerospace.toml;

  # Expose Marta config to Library/Application Support.
  home.file."Library/Application Support/org.yanex.marta/conf.marco".source =
    ./configs/marta-manual/conf.marco;

  home.sessionPath = [
    "/Users/adam/.local/bin"
    "/opt/homebrew/opt/libpq/bin"
    "/Users/adam/.bun/bin"
  ];

  home.sessionVariables = {
    EDITOR = "zed --wait";
    VISUAL = "zed --wait";
    SSH_AUTH_SOCK = "/Users/adam/.bitwarden-ssh-agent.sock";
  };

  # Optionally, include additional user packages.
  home.packages = [ ];

  # Configure the Starship prompt without managing shell integration.
  programs.starship = {
    enable = true;
    settings = {
      # Don't insert a blank line between prompts.
      add_newline = false;

      # Example prompt formatting (single line, no line break).
      format = "$directory$git_branch$git_state$git_status$cmd_duration $character";

      # Customize the prompt symbols.
      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[✗](bold red)";
      };
    };
  };

}
