{ config, pkgs, inputs, ... }:

let
    dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
    create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
    configs = {
        niri = "niri";
        alacritty = "alacritty";
        rofi = "rofi";
    };
in

{
    home.username = "joeysacct";
    home.homeDirectory = "/home/joeysacct";
    programs.git.enable = true;
    home.stateVersion = "26.05";

    programs.bash = {
        enable = true;
        shellAliases = {
            btw = "echo nixos works!";
        };

        bashrcExtra = ''
            fastfetch
        '';
    };

    services.udiskie = {
        enable = true;
        settings = {
            program_options = {
                file_manager = "${pkgs.kdePackages.dolphin}/bin/dolphin";
            };
        };
    };

    xdg.configFile = builtins.mapAttrs (name: subpath: {
        source = create_symlink "${dotfiles}/${subpath}/";
        recursive = true;
    }) configs;

    home.packages = with pkgs; [
        swaybg
        nerd-fonts.cousine
        fastfetch
        psmisc
        spotify-qt
    ];
}
