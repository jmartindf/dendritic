# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{
  df.base.dns = {

    nixos = { host, ... }: {
      environment.etc.fqdn.text = "${host.fqdn}";

      # Manage DNS through systemd-resolved
      networking.resolvconf.enable = false;

      services = {
        # Manage DNS through systemd-resolved
        resolved = {
          enable = true;

          settings.Resolve = {
            Domains = [
              "home.thosemartins.family"
              "desertflood.com"
              "df.fyi"
              host.tsdomain
            ];

            FallbackDNS = [
              "1.1.1.1"
              "1.0.0.1"
              "2606:4700:4700::1111"
              "2606:4700:4700::1001"
            ];
          };
        };
      };
    };

  };
}
