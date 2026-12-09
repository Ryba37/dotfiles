{ pkgs, ... }: {
  programs.git = {
    enable = true;
    settings = {
      user.name = "Ryba37";
      user.email = "pidchenkomatvii@gmail.com";
      init.defaultBranch = "master";
      init.defaultObjectFormat = "sha256";
    };
  };
}
