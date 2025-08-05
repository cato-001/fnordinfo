{ pkgs, ... }:

let
  layoutFile = builtins.toFile ''
    tab {
      pane command="${pkgs.clock-rs}/bin/clock-rs"
    }
  '';
  scriptFile = builtins.toFile ''
    #!/usr/bin/env bash
    ${pkgs.zellij}/bin/zellij --layout ${layoutFile}
  ''
in pkgs.stdenv.mkDerivation {
  name = "fnordinfo";
  dontUnpack = true;
  installPhase = "install -D ${scriptFile} -t $out/bin/";
}
