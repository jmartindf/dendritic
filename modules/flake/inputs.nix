# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{ inputs, ... }:
{

  config = {
    flake-file.inputs = {
      darwin = {
        url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
        inputs.nixpkgs.follows = "nixpkgs-darwin";
      };

      disko = {
        url = "github:nix-community/disko";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      nixos-facter-modules.url = "github:numtide/nixos-facter-modules";
    };

  };
}
