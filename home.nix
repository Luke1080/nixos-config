{ config, pkgs, inputs, osConfig, ... }:

let
  mkExtension = slug: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
    installation_mode = "force_installed";
  };
in
{
  imports = [
    inputs.zen.homeModules.beta
  ];

  home.username = "lucash";
  home.homeDirectory = "/home/lucash";
  home.stateVersion = "26.11";

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;

    policies = {
      DisableTelemetry = true;
      DisablePocket = true;
      DisableFirefoxStudies = true;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };

      ExtensionSettings = {
        "uBlock0@raymondhill.net"                        = mkExtension "ublock-origin";
        "{446900e4-71c2-419f-a6a7-df9c091e268b}"         = mkExtension "bitwarden-password-manager";
        "sponsorBlocker@ajay.app"                        = mkExtension "sponsorblock";
        "{762f9885-5a13-4abd-9c77-433dcd38b8fd}"         = mkExtension "return-youtube-dislikes";
        "deArrow@ajay.app"                               = mkExtension "dearrow";
        "ATBC@EasonWong"                                 = mkExtension "adaptive-tab-bar-colour";
        "enhancerforyoutube@maximerf.addons.mozilla.org" = mkExtension "enhancer-for-youtube";
        "{2e5ff8c8-32fe-46d0-9fc8-6b8986621f3c}"         = mkExtension "search_by_image";
        "{09acf9ff-55d4-4366-a1a9-c9b3c8877c09}"         = mkExtension "sink-it-for-reddit";
        "webcast-reloaded@warren-bank.github.io"         = mkExtension "webcast-reloaded";
        "{91aa3897-2634-4a8a-9092-279db23a7689}"         = mkExtension "zen-internet";
      };
    };

    profiles.default = {
      id = 0;
      isDefault = true;

      mods = [
        "642854b5-88b4-4c40-b256-e035532109df" # Transparent Zen
        "b51ff956-6aea-47ab-80c7-d6c047c0d510" # Disable Status Bar
        "4a222d82-2803-4ed2-a390-90abfce4f195" # Back Fwd Always Hidden
        "bc25808c-a012-4c0d-ad9a-aa86be616019" # sleek border
        "5bb07b6e-c89f-4f4a-a0ed-e483cc535594" # Custom MenuButton
        "599a1599-e6ab-4749-ab22-de533860de2c" # Pimp your PiP
        "5941aefd-67b0-453d-9b62-9071a31cbb0d" # Smaller Compact Mode
      ];
    };
  };

  # Niri (.kdl configs - shared across both hosts)
  xdg.configFile."niri" = {
    source = ./dotfiles/niri;
    recursive = true;
  };

  # Noctalia (portable store symlink on vm, live-editable symlink on desktop)
  home.file.".local/state/noctalia/settings.toml".source =
    if osConfig.networking.hostName == "nixos-vm" then
      ./dotfiles/noctalia/vm/settings.toml
    else
      config.lib.file.mkOutOfStoreSymlink "/home/lucash/nixos-config/dotfiles/noctalia/desktop/settings.toml";

  # Randomized fetch wrapper (presets 1, 2, 3, and 5)
    home.packages = [
      (pkgs.writeShellScriptBin "fetch" ''
        case $((RANDOM % 4)) in
          0) exec ${pkgs.fetch}/bin/fetch --shading-chars " ⠁⠃⠇⠏⠟⠿⣿" --height 40 --depth 1.8 --size 1.2 "$@" ;;
          1) exec ${pkgs.fetch}/bin/fetch --shading-chars " .'^\",:;Il!i><~+_-?][}{1)(|/tfjrxnuvczXYUJCLQ0OZmwqpdbkhao*#MW&8%B@\$" --height 42 --depth 1.8 --size 1.2 "$@" ;;
          2) exec ${pkgs.fetch}/bin/fetch --shading-chars " ·∘○◎●" --height 38 --depth 1.6 --size 1.2 "$@" ;;
          3) exec ${pkgs.fetch}/bin/fetch --shading-mode sextants --height 48 --depth 1.0 --size 1.1 "$@" ;;
        esac
      '')
    ];
  # Wallpapers
  home.file."Pictures/Wallpapers" = {
    source = ./wallpapers;
    recursive = true;
  };
  
  # Steam Millennium (1:1 config, plugins, and themes)
  xdg.configFile."millennium/config.json".source = pkgs.lib.mkForce (config.lib.file.mkOutOfStoreSymlink "/home/lucash/nixos-config/dotfiles/millennium/config.json");
  xdg.dataFile."millennium/plugins" = {
    source = ./dotfiles/millennium/plugins;
    recursive = true;
  };
  xdg.dataFile."Steam/millennium/themes" = {
    source = ./dotfiles/millennium/themes;
    recursive = true;
  };

  # Ghostty (config & custom.css)
  xdg.configFile."ghostty" = {
    source = ./dotfiles/ghostty;
    recursive = true;
  };
}
