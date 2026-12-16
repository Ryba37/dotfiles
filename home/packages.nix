{ pkgs, ... }: {

  nixpkgs.config.allowUnfree = true;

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

    intellij-idea
    discord
    obsidian
    rectangle
    mos
    transmission_4-mac
    betterdisplay
    coconutbattery
  ];
}
