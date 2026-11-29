# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_: {
  df.services.letsencrypt = { host, ... }: {
    nixos.security.acme = {
      acceptTerms = true;
      defaults.email = host.desertflood.defaultUser.emails.desertflood.email;
    };
  };
}
