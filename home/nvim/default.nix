{ pkgs, config, ... }: {
  home.packages = with pkgs; [
    neovim
    nixfmt
    tree-sitter
  ];
  home.sessionVariables.EDITOR = "nvim";

  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/home/nvim/config";
}
