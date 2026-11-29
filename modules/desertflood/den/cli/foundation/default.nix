# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{ df, ... }:
let
  foundation = {

    description = "These CLI tools go everywhere";

    includes = [
      df.cli.foundation.coreutils
      df.cli.foundation.bat
      df.cli.foundation.eza
      df.cli.foundation.fish
      df.cli.foundation.ripgrep
    ];

    nixos = { pkgs, ... }: {
      environment.systemPackages = defaultPackages pkgs;
    };

    darwin = { pkgs, ... }: {
      environment.systemPackages = defaultPackages pkgs;
    };

  };

  defaultPackages = pkgs: [
    pkgs._1password-cli
    pkgs.cacert
    pkgs.curl
    pkgs.direnv
    pkgs.eza
    pkgs.fd # simple, fast and user-friendly alternative to find
    pkgs.ghostty.terminfo
    pkgs.git
    pkgs.gum
    pkgs.just # Handy way to save and run project-specific commands
    pkgs.local.fqdn
    pkgs.nixos-rebuild-ng
    pkgs.rsync
    pkgs.sd # Intuitive find & replace CLI (sed alternative)
    pkgs.vim
    pkgs.wget
  ];
in
{
  df.cli = {
    inherit foundation;
  };
}
