{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  # chaotic.scx.enable = true;
  # chaotic.scx.scheduler = "scx_lavd";

  boot.kernelPackages = pkgs.linuxPackages_cachyos;
  boot.loader.grub = { # noooooooo grub moment
    enable = true;
    efiSupport = true;
    device = "nodev";
    useOSProber = true;
  };
  boot.loader.efi.efiSysMountPoint = "/boot/efi";
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  networking.networkmanager.enable = true;

  time.timeZone = "America/Chicago";

  # Enable the X11 windowing system.
  # services.xserver = {
  #   enable = true;
  #   autoRepeatDelay = 200;
  #   autoRepeatInterval = 35;
  #   windowManager.niri.enable = true;  
  # };
  services.desktopManager.plasma6.enable = true;
  programs.niri.enable = true;
  services.displayManager.ly.enable = true;

  # Enable sound.
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  
  hardware.bluetooth.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.udisks2.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.joeysacct = {
   isNormalUser = true;
   uid=1000;
   extraGroups = [ "wheel" "networkmanager" "audio" "video" "input"]; # Enable ‘sudo’ for the user.
   packages = with pkgs; [
     tree
   ];
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];

    config =  {
        common.default = ["gtk"];
    };
  };

  nixpkgs.config.allowUnfree = true;

  programs.steam = {
    enable=true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = false;
  };

  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    alacritty
    niri # needed for niri.
    xwayland-satellite # needed for niri.
    swaybg # background
    rofi # launcher
    inputs.noctalia.packages.${pkgs.system}.default
    quickshell
    discord
    spotify
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.05";
}
