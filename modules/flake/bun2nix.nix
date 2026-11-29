# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_: {
  config = {

    perSystem =
      {
        inputs',
        ...
      }:
      {
        devshells.default.packages = [
          inputs'.bun2nix.packages.default
        ];
      };

    flake-file.inputs.bun2nix = {
      url = "github:nix-community/bun2nix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        systems.follows = "systems";
        treefmt-nix.follows = "treefmt-nix";
      };
    };

  };
}
