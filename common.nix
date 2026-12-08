{ config, pkgs, inputs, ... }:

{
  # Nix settings
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  # Graphics & Niri
  hardware.graphics.enable = true;
  programs.niri.enable = true;

  # Services
  services.displayManager.sddm.enable = true;
  services.xserver.enable = true;
  services.openssh.enable = true;
  services.gvfs.enable = true;

  # Kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Networking
  networking.networkmanager.enable = true;

  # Time & Locale
  time.timeZone = "America/Los_Angeles";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Keymap
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # User
  users.users."lucash" = {
    isNormalUser = true;
    description = "Lucas Hamilton";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # Home Manager
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = { inherit inputs; };
    users.lucash = import ./home.nix;
  };

  # System packages
  programs.steam.enable = true;

  environment.systemPackages = with pkgs; [
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    fetch
    ghostty
    git
    xwayland-satellite
    noctalia
  ];

  system.stateVersion = "26.11";
}
