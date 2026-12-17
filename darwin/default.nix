{ pkgs, inputs, ... }:
let
  helium = pkgs.callPackage ./helium { };
in
{

  environment.systemPackages = [
    inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  system.activationScripts.postActivation.text = ''
    /usr/bin/osascript -l JavaScript -e '
      ObjC.import("AppKit");
      function run(argv) {
        const img = $.NSImage.alloc.initWithContentsOfFile(argv[0]);
        if (img.isNil()) return "icon not loaded";
        return $.NSWorkspace.sharedWorkspace.setIconForFileOptions(img, argv[1], 0);
      }
    ' ${./helium/icon.icns} "/Applications/Nix Apps/Helium.app" || true
  '';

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

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  system.defaults.trackpad = {
    Clicking = true;
    TrackpadRightClick = true;
    TrackpadThreeFingerDrag = false;
    Dragging = false;
    DragLock = false;
  };

  system.defaults.finder = {
    AppleShowAllExtensions = true;
    ShowPathbar = true;
    FXPreferredViewStyle = "Nlsv";
    FXEnableExtensionChangeWarning = false;
  };

  system.stateVersion = 6;
}
