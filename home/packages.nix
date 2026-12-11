{ pkgs, ... }: {
  home.packages = with pkgs; [
    bun
    eza
    fastfetch
    gh
    git
    nodejs
    opencode
    ripgrep
    rustup
    jdk25

    mole-cleaner
  ];
}
