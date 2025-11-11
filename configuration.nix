{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/system/base.nix
    ./modules/desktop/gnome.nix
    ./modules/users/mr2.nix
  ];

  system.stateVersion = "24.05";
}
