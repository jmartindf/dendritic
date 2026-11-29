# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_:
let
  bat = {

    nixos =
      { pkgs, ... }:
      # builtins.traceVerbose "evaluating bat aspect on ${host.name} as part of df.cli.foundation.bat" {
      {
        programs.bat = {
          enable = true;
          settings = batSettingsForNixOS;
        };

        environment = {
          shellAliases = {
            cat = "bat";
          };
          variables = {
            PAGER = "bat";
            MANPAGER = "${pkgs.coreutils-full}/bin/env BATMAN_IS_BEING_MANPAGER=yes ${pkgs.bashNonInteractive}/bin/bash ${pkgs.bat-extras.batman}/bin/batman";
          };

          systemPackages = defaultPackages pkgs;
        };
      };

    darwin = { pkgs, ... }: {
      environment = {
        shellAliases = {
          cat = "bat";
        };
        variables = {
          PAGER = "bat";
          MANPAGER = "${pkgs.coreutils-full}/bin/env BATMAN_IS_BEING_MANPAGER=yes ${pkgs.bashNonInteractive}/bin/bash ${pkgs.bat-extras.batman}/bin/batman";
        };
        systemPackages = defaultPackages pkgs;
      };
    };

    homeManager =
      {
        host,
        lib,
        ...
      }:
      {
        programs = {
          # https://github.com/sharkdp/bat
          # https://nix-community.github.io/home-manager/options.xhtml#opt-programs.bat.enable
          bat =
            if lib.hasSuffix "darwin" host.system then
              {
                enable = true;

                # config = lib.mkIf pkgs.stdenv.isDarwin batSettings;
                config = batSettingsForHM;
              }
            else
              { };
        };
      };
  };

  defaultPackages = pkgs: [
    pkgs.bat # A cat(1) clone with syntax highlighting and Git integration
    pkgs.bat-extras.batgrep
    pkgs.bat-extras.batman
    pkgs.bat-extras.batwatch
  ];

  batSettingsForHM = {
    italic-text = "always";
    map-syntax = batSettingsMap;
    pager = "less --raw-control-chars --quit-if-one-screen --mouse";
  };

  batSettingsForNixOS = {
    italic-text = batSettingsItalic;
    map-syntax = builtins.concatMap (elem: [ "'${elem}'" ]) batSettingsMap;
    pager = "'${batSettingsPager}'";
  };

  batSettingsItalic = "always";
  batSettingsMap = [ ".ignore:Git Ignore" ];
  batSettingsPager = "less --raw-control-chars --quit-if-one-screen --mouse";

in
{
  df.cli.foundation = {
    inherit bat;
  };
}
