# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{ inputs, ... }:
{
  imports = [
    # inputs.git-hooks-nix.flakeModule
  ];

  config = {

    perSystem =
      {
        config,
        inputs',
        pkgs,
        self',
        system,
        ...
      }:
      {
        # pre-commit.settings.hooks.nixpkgs-fmt.enable = true;
        #
        # devshells.default = {
        #   packages = [ config.pre-commit.settings.enabledPackages ];
        #   startup.hook.text = "${config.pre-commit.shellHook}";
        # };
      };

    flake-file.inputs.git-hooks-nix = {
      url = "github:cachix/git-hooks.nix";

      inputs = {
        flake-compat.follows = "flake-compat";
        nixpkgs.follows = "nixpkgs";
      };
    };

  };
}
