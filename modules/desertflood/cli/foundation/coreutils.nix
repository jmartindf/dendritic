# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_:
let
  coreutils = {

    includes = [
    ];

    nixos = { pkgs, ... }: {
      environment.systemPackages = defaultPackages pkgs;
    };

    darwin = { pkgs, ... }: {
      environment.systemPackages = defaultPackages pkgs;
    };

  };

  defaultPackages = pkgs: [
    pkgs.coreutils-full
    pkgs.dust # du + rust = dust. Like du but more intuitive
    pkgs.findutils
    pkgs.gdu # TUI disk usage analyzer
    pkgs.glow # Render markdown on the CLI, with pizzazz!
    pkgs.gnused
    pkgs.less # More advanced file pager than 'more'
    pkgs.ntfy-sh # Push notifications made easy
  ];
in
{
  df.cli.foundation = {
    inherit coreutils;
  };
}
