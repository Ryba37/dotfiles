{ ... }: {
  programs.fish = {
    enable = true;

    shellAliases = {
      v = "nvim";
      sv = "sudo nvim";
      ls = "eza --group-directories-first";
    };

    functions = {
      fish_greeting = "";
      fish_command_not_found = ''
        echo "$argv[1]? never heard about it."
      '';
    };

    interactiveShellInit = ''
      set -gxa PATH /opt/homebrew/bin /opt/homebrew/sbin
    '';
  };
}
