{ pkgs }:
pkgs.mkShell {
  packages = [
    pkgs.go
  ];

  env = {
    CUSTOM_ENV = "yes :)";
  };
}
