{ config, pkgs, ... }:

{
  xsession.enable = true;
  xsession.windowManager.bspwm = {
    enable = true;
    monitors = {
      "eDP-1" = [ "I" "II" "III" "IV" "V" ];
    };
    settings = {
      border_width = 2;
      window_gap = 6;
      split_ratio = 0.52;
      borderless_monocle = true;
      gapless_monocle = true;
      focus_follows_pointer = true;   # cuts a click out of every focus change
      pointer_follows_focus = false;
      single_monocle = false;
    };
    startupPrograms = [
      "sxhkd"
    ];
  };

  services.sxhkd = {
    enable = true;
    keybindings = {
      "super + Return" = "st";
      "super + d" = "dmenu_run";
      "super + shift + q" = "bspc node -c";
      "super + shift + r" = "bspc wm -r";
      "super + {1-5}" = "bspc desktop -f '^{1-5}'";
      "super + shift + {1-5}" = "bspc node -d '^{1-5}'";
      "super + {h,j,k,l}" = "bspc node -f {west,south,north,east}";
      "super + shift + {h,j,k,l}" = "bspc node -s {west,south,north,east}";
      "super + f" = "bspc desktop -l next";
      "super + shift + space" = "bspc node -t floating";
    };
  };

  home.pointerCursor = {
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
    x11.enable = true;
  };
}
