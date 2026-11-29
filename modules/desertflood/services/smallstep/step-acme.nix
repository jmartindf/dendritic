# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_: {
  df.step-acme = { host, ... }: {

    security.acme = {
      acceptTerms = true;

      defaults = {
        server = "${host.desertflood.step-ca.url}/acme/acme/directory";
        renewInterval = "*:0/20"; # every 20 minutes
        inherit (host.desertflood.defaultUser.emails.desertflood) email;
      };

    };

  };
}
