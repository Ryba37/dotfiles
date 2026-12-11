{ pkgs ... }: {
    
    home.packages = with pkgs; [
            llvmPackages_23.clang-unwrapped
    ]
    home.file.".clang-format".source = "./clang-format";
}
