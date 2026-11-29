# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{ inputs, lib, ... }:
{

  imports = [
    (inputs.den.flakeModule or { })
    inputs.flake-aspects.flakeModule
    (inputs.dendrix.vic-vix.filter (lib.hasSuffix "mk-os.nix"))
  ];

  config = {

    flake-file.inputs = {
      den.url = "github:denful/den/890c5a3405856570ced052811d064b0a06e4ba61";

      dendrix = {
        url = "github:vic/dendrix";
        inputs.import-tree.follows = "import-tree";
        inputs.nixpkgs-lib.follows = "nixpkgs-lib";
      };

      flake-aspects.url = "github:vic/flake-aspects";
    };

  };
}
