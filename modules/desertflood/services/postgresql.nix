# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_: {
  df.services.postgresql.nixos =
    { pkgs, ... }:
    {

      config = {

        services = {

          postgresql = {
            enable = true;
            package = pkgs.postgresql_17;

            # system root user is postgres admin user (`postgres`)
            identMap = # identMap
              ''
                postgres root postgres
              '';
          };

        }; # end `services` block

      }; # end Nix OS module config block

    }; # end `postgresql` Nix OS module
}
