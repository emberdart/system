# man 5 configuration.nix
# nixos-help
{ config, pkgs, lib, hostname, domain, username, homeDirectory, internalIPv4, externalIPv4, localIPv6, globalIPv6, ... }:
{
  imports =
    [
      ./configuration-common.nix
      (fetchTarball "https://github.com/musnix/musnix/tarball/master")
      ./environment.nix
      ./hardware.nix
      ./networking.nix
      ./programs.nix
      ./security.nix
      ./services.nix
      ./systemd.nix
      ./users/ember/home.nix
    ];
  
  musnix = {
    enable = true;
    rtcqs.enable = true;
    kernel.packages = pkgs.linuxPackages_latest;
  };
  
  # Don't do this for servers!
  #specialisation.testing.configuration = {
  #  boot.kernelPackages = lib.mkForce pkgs.linuxPackages_testing; # linuxKernel.kernels.linux_testing
  #};

  # specialisation.NVIDIA_Open.configuration = {
  #   hardware.nvidia.open = lib.mkForce true;
  # };

  specialisation.nvidia_offload.configuration = {
    hardware.nvidia.prime.offload.enable = lib.mkForce true;
    hardware.nvidia.prime.offload.enableOffloadCmd = lib.mkForce true;
    hardware.nvidia.prime.sync.enable = lib.mkForce false;
    hardware.nvidia.powerManagement.finegrained = lib.mkForce false;
    # services.displayManager.plasma-login-manager.wayland.enable = lib.mkForce false;
    # services.displayManager.defaultSession = "plasmax11";
  };

  # specialisation.nvidia_sync.configuration = {
  #   hardware.nvidia.prime.offload.enable = lib.mkForce false;
  #   hardware.nvidia.prime.offload.enableOffloadCmd = lib.mkForce false;
  #   hardware.nvidia.prime.sync.enable = lib.mkForce true;
  #   hardware.nvidia.powerManagement.finegrained = lib.mkForce true;
  #   # services.displayManager.plasma-login-manager.wayland.enable = lib.mkForce false;
  #   # services.displayManager.defaultSession = "plasmax11";
  # };

  # specialisation.musl.configuration = {
  #   nixpkgs.hostPlatform = {
  #     system = "x86_64-linux";
  #     config = "x86_64-unknown-linux-musl";
  #   };
  #   nixpkgs.buildPlatform = {
  #     system = "x86_64-linux";
  #     config = "x86_64-unknown-linux-gnu";
  #   };
  #   hardware.graphics.enable32Bit = lib.mkForce false;
  #   hardware.nvidia = lib.mkForce {};
  #   home-manager = {
  #     users = {
  #       ember = {
  #         i18n = {
  #           glibcLocales = pkgs.glibcLocales.override {
  #             allLocales = false;
  #             locales = [ "en_GB.UTF-8/UTF-8" ];
  #           };
  #         };
  #       };
  #     };
  #   };
  #   programs.gamemode = {
  #     enable = lib.mkForce false;
  #   };
  #   services.xserver.videoDrivers = lib.mkForce ["vesa"];
  # };

  # specialisation.server-mode.configuration = {
  #   environment.systemPackages = import ./packages/console/packages.nix pkgs;
  #   services.xserver.enable = lib.mkForce false;
  #   services.xserver.displayManager.sddm.enable = lib.mkForce false;
  #   services.xserver.desktopManager.plasma5.enable = lib.mkForce false;
  # };
# 
  # specialisation.cinnamon.configuration = {
  #   services.xserver.displayManager.sddm.enable = lib.mkForce false;
  #   services.xserver.displayManager.lightdm.enable = true;
  #   services.xserver.desktopManager.plasma5.enable = lib.mkForce false;
  #   services.xserver.desktopManager.cinnamon.enable = true;
  #   services.cinnamon.apps.enable = true;
  # };
# 
  # specialisation.gnome.configuration = {
  #   services.xserver.displayManager.sddm.enable = lib.mkForce false;
  #   services.xserver.displayManager.lightdm.enable = true;
  #   services.xserver.desktopManager.plasma5.enable = lib.mkForce false;
  # };
# 
  # specialisation.surf.configuration = {
  #   services.xserver.displayManager.sddm.enable = lib.mkForce false;
  #   services.xserver.displayManager.lightdm.enable = true;
  #   services.xserver.desktopManager.plasma5.enable = lib.mkForce false;
  #   services.xserver.desktopManager.surf-display.enable = true;
  #   services.xserver.desktopManager.surf-display.defaultWwwUri = "https://jolharg.com";
  # };
# 
  # specialisation.retroarch.configuration = {
  #   services.xserver.displayManager.sddm.enable = lib.mkForce false;
  #   services.xserver.displayManager.lightdm.enable = true;
  #   services.xserver.desktopManager.plasma5.enable = lib.mkForce false;
  #   services.xserver.desktopManager.retroarch.enable = true;
  # };
# 
  # specialisation.pantheon.configuration = {
  #   services.xserver.displayManager.sddm.enable = lib.mkForce false;
  #   services.xserver.displayManager.lightdm.enable = true;
  #   services.xserver.desktopManager.plasma5.enable = lib.mkForce false;
  #   services.xserver.desktopManager.pantheon.enable = true;
  # };
# 
  # specialisation.enlightenment.configuration = {
  #   services.xserver.displayManager.sddm.enable = lib.mkForce false;
  #   services.xserver.displayManager.lightdm.enable = true;
  #   services.xserver.desktopManager.plasma5.enable = lib.mkForce false;
  #   services.xserver.desktopManager.enlightenment.enable = true;
  # };
}
