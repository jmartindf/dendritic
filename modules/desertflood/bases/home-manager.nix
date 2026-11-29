# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{
  inputs,
  lib,
  ...
}:
let
  home-manager = {
    nixos.home-manager = nixDarwinHomeManager;
    darwin.home-manager = nixDarwinHomeManager;

    # Let Home Manager install and manage itself.
    homeManager.programs.home-manager.enable = true;
  };

  nixDarwinHomeManager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    overwriteBackup = true;
  };
in
{
  imports = [ inputs.home-manager.flakeModules.home-manager ];

  config = {

    # Home Manager is enabled on a host when one of its users has the
    # `homeManager` class. Users used to default to that class; they now
    # default to `user`, so opt every user back in.
    den.schema.user.classes = lib.mkDefault [ "homeManager" ];

    df.base = {
      inherit home-manager;
    };

    flake-file.inputs.home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };
}
