{ config, pkgs, ... }:

{
  home.username = "rowan";
  home.homeDirectory = "/home/rowan";
  home.stateVersion = "25.05";

  imports = [
    ./bspwm.nix
    ./st.nix
    ./neovim.nix
  ];

  programs.home-manager.enable = true;

  # No picom/compositor here by design — kept off for lowest input
  # latency, matching the desktop build's no-compositor decision.
  home.packages = with pkgs; [
    dmenu
    sxhkd
    feh
  ];
}
