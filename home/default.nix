{ ... }: {
  imports = [
    ./packages.nix
    ./git.nix
    ./fish
    ./starship
    ./mediocritty
    ./nvim
    ./clang
  ];

  home = {
    username = "matvii";
    homeDirectory = "/Users/matvii";
    stateVersion = "26.05";

    sessionPath = [
      "$HOME/.nix-profile/bin"
      "/nix/var/nix/profiles/default/bin"
      "$HOME/.local/bin"
      "$HOME/.cargo/bin"
    ];

    sessionVariables = {
      HOMEBREW_NO_ANALYTICS = "1";
      HOMEBREW_NO_AUTO_UPDATE = "1";
      HOMEBREW_NO_ENV_HINTS = "1";
      HOMEBREW_NO_INSTALL_CLEANUP = "1";
      HOMEBREW_NO_UPDATE_REPORT_NEW = "1";
    };
  };

  programs.home-manager.enable = true;
}
