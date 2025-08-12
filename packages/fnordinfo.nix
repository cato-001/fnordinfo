{ pkgs, ... }:

pkgs.stdenv.mkDerivation {
  name = "fnordinfo";
  dontUnpack = true;
  installPhase = ''
    mkdir $out/bin -p
    echo '
    layout {
      tab {
        pane {
          command "${pkgs.clock-rs}/bin/clock-rs"
          borderless true
          size 10
        }
        pane split_direction="vertical" {
          pane size="80%"
          pane size="20%"
        }
      }
    }
    ' > $out/layout.kdl
    echo "#!/usr/bin/env bash
    ${pkgs.zellij}/bin/zellij --layout $out/layout.kdl" > $out/bin/fnordinfo
    chmod +x $out/bin/fnordinfo
  '';
}
