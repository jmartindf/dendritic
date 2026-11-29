# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_:
let
  ripgrep = {

    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = defaultPackages pkgs;
      };

    darwin = { pkgs, ... }: {
      environment.systemPackages = defaultPackages pkgs;
    };

    # https://github.com/BurntSushi/ripgrep/blob/master/GUIDE.md#configuration-file
    homeManager.programs.ripgrep = {
      enable = true;

      arguments = [
        "--max-columns=150"
        "--max-columns-preview"
        "--hidden"
        "--glob=!.git/*"
        "--colors=line:none"
        "--colors=line:style:bold"
        "--smart-case"
      ];
    };

  };

  defaultPackages = pkgs: [
    pkgs.ripgrep # the usability of The Silver Searcher with the raw speed of grep
  ];
in
{
  df.cli.foundation = {
    inherit ripgrep;
  };
}
