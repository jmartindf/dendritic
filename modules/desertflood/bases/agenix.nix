# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{ inputs, ... }:
{
  df.agenix.nixos =
    { config, ... }:
    let
      cfg = config;
    in
    {
      imports = [
        inputs.agenix.nixosModules.default
        inputs.agenix-rekey.nixosModules.default
      ];

      age.rekey = {
        storageMode = "local";
        masterIdentities = [
          ../../../.secrets/identity-yubikey1.pub
          ../../../.secrets/identity-yubikey2.pub
        ];
        localStorageDir = ../../../.secrets/${cfg.networking.hostName};
      };
    };
}
