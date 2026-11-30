# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{ inputs, ... }: {
  df.base.nix-config = {

    nixos = {
      nix = {

        registry.nixpkgs.to = {
          type = "path";
          path = inputs.nixpkgs;
        };
        nixPath = [ "nixpkgs=flake:nixpkgs" ];

        settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];

          substituters = [
            "https://cache.nixos.org"
            "https://nix-community.cachix.org"
            "https://nixpkgs-python.cachix.org"
            "https://attic.desertflood.com/df-test"
          ];

          trusted-public-keys = [
            "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
            "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
            "nixpkgs-python.cachix.org-1:hxjI7pFxTyuTHn2NkvWCrAUcNZLNS3ZAvfYNuYifcEU="
            "df-test:nGcIjsIXVK/SZON7K4/IVCJPZ2PjNSRFyB2RBDHMPsU="
          ];

          always-allow-substitutes = true;
          auto-optimise-store = true;
        };

        # Run a weekly garbage collection
        # Clean up any profiles older than 21 days
        gc = {
          dates = "weekly";
          automatic = true;
          persistent = true;
          randomizedDelaySec = "45min";
          options = "--delete-older-than 21d";
        };

      };
    };

  };
}
