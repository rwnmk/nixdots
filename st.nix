{ config, pkgs, ... }:

let
  # st with the same minlatency-style low-latency patch approach used on
  # the desktop config. Swap config.h / patches here as you finalize them.
  st-low-latency = pkgs.st.overrideAttrs (old: {
    # Tune this down further if you confirm the same minlatency value
    # you used on the desktop build; 8ms is a reasonable starting point
    # for a laptop without the same precision-tuned patch yet.
    postPatch = (old.postPatch or "") + ''
      substituteInPlace config.def.h \
        --replace 'minlatency = 8' 'minlatency = 2' || true
      substituteInPlace config.def.h \
        --replace 'maxlatency = 33' 'maxlatency = 16' || true
    '';
  });
in
{
  home.packages = [ st-low-latency ];

  # st has no terminfo override needed beyond what nixpkgs ships, but
  # set TERM expectations explicitly for st-256color compatibility.
  home.sessionVariables = {
    TERMINAL = "st";
  };
}
