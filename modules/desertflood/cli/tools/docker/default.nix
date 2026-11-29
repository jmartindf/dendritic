# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{ df, ... }:
let
  docker = {

    description = "Tools for managing Docker, Docker Compose, and containers.";

    includes = [
      df.cli.tools.docker._ # Automatically include all child tools
    ];
  };
in
{
  df.cli.tools = {
    inherit docker;
  };
}
