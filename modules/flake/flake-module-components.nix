# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{ inputs, ... }:
{
  imports = [
    (inputs.flake-parts.flakeModules.modules or { })
    (inputs.flake-file.flakeModules.default or { })
    (inputs.flake-file.flakeModules.import-tree or { })
  ];

  config = {

    flake-file.outputs = # nix
      ''
        inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules)
      '';

    flake-file.inputs = {
      flake-file.url = "github:denful/flake-file";

      flake-parts = {
        url = "github:hercules-ci/flake-parts";
        inputs.nixpkgs-lib.follows = "nixpkgs-lib";
      };

      import-tree.url = "github:vic/import-tree";
    };

  };
}
