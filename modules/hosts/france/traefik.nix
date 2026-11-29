# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_: {
  den.aspects.france.nixos.desertflood.services.traefik = {
    domains = [
      {
        main = "desertflood.com";
        sans = [ "*.desertflood.com" ];
      }
      {
        main = "pds.wordflood.net";
        sans = [ "*.pds.wordflood.net" ];
      }
      {
        main = "thosemartins.family";
        sans = [ "*.thosemartins.family" ];
      }
      {
        main = "df.fyi";
        sans = [ "*.df.fyi" ];
      }
    ];

    letsencrypt = {
      enable = true;
      acme-dns = true;
      tailscaleCerts = true;
      production = true;
      defaultResolver = "dns-acme-dns";
    };
  };

}
