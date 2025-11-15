{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        pythonPackages = pkgs.python3Packages;
      in rec {
        packages = rec {
          default = rfactortools;

          rfactortools = pythonPackages.buildPythonPackage rec {
            pname = "rfactortools";
            version = "0.4.0";

            src = ./.;

            pyproject = true;
            build-system = [ pythonPackages.setuptools ];

            doCheck = false;

            propagatedBuildInputs = with pythonPackages; [
              setuptools
              pillow
              tkinter
            ];
          };
        };
      }
    );
}
