{
  description = "Python devshell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux"; # Change to "aarch64-darwin" for Apple Silicon, etc.
      pkgs = nixpkgs.legacyPackages.${system};

      # Bundle Python with packages available in nixpkgs
      pythonEnv = pkgs.python3.withPackages (
        ps: with ps; [
          requests
          numpy
          pytest
        ]
      );
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pythonEnv
          pkgs.python3
          # Optional: add tools like uv, ruff, or poetry if you manage a venv
          # pkgs.uv
        ];
      };
    };
}
