{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "based";

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
