# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{
  df,
  ...
}:
{
  # Host-only: den.default is walked at the host and at each user, so a
  # { host } aspect there would apply once per user too. Instead, include
  # at the host level and at the user level. The user level won't re-walk
  # the host classes
  den.schema.host.includes = [ df.base ];
  den.schema.user.includes = [ df.base ];

  df.base = {
    description = "Common to all machines, whether server, desktop, or something else";

    includes = [
      df.base.dns
      df.base.home-manager
      df.base.nix-config
      df.base.openssh
      df.base.security
      df.cli
      df.cli.foundation
    ];

  };
}
