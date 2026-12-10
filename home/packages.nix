{ pkgs, ... }: {
  home.packages = with pkgs; [
    bun
    eza
    fastfetch
    gh
    ghidra
    git
    nodejs
    opencode
    ripgrep
    rustup
    jdk25
    mole-cleaner

    llvmPackages_23.clang-unwrapped
  ];
}
