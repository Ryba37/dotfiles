{ pkgs, ... }: {
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  nix.package = pkgs.lix;
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = [ "matvii" ];
  };

  users.users.matvii.home = "/Users/matvii";
  system.primaryUser = "matvii";

  programs.fish.enable = true;

  system.defaults.dock = {
    autohide = true;
    autohide-delay = 0.0;
    autohide-time-modifier = 0.3;
    show-recents = false;
    mru-spaces = false; # не переставлять рабочие столы по частоте использования
  };

  system.defaults.trackpad = {
    Clicking = true; # tap to click
    TrackpadRightClick = true; # правый клик двумя пальцами
    TrackpadThreeFingerDrag = true;
  };

  # Finder - пример, раскомментируй что нужно
  # system.defaults.finder = {
  #   AppleShowAllExtensions = true;
  #   AppleShowAllFiles = true;          # скрытые файлы
  #   ShowPathbar = true;
  #   ShowStatusBar = true;
  #   FXPreferredViewStyle = "Nlsv";     # Nlsv список, icnv иконки, clmv колонки, Flwv галерея
  #   FXEnableExtensionChangeWarning = false;
  #   _FXShowPosixPathInTitle = true;    # полный путь в заголовке окна
  # };
  # Все опции: https://nix-darwin.github.io/nix-darwin/manual/ (ищи system.defaults.finder)

  system.stateVersion = 6;
}
