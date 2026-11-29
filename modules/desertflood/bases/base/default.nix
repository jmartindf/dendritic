# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{
  df,
  ...
}:
{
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
