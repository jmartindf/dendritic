# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{
  df,
  ...
}:
let

  defaultPackages = pkgs: [
    pkgs._1password-cli
    pkgs.bat # A cat(1) clone with syntax highlighting and Git integration
    pkgs.bat-extras.batgrep
    pkgs.bat-extras.batman
    pkgs.bat-extras.batwatch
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
    pkgs.ripgrep # the usability of The Silver Searcher with the raw speed of grep
    pkgs.rsync
    pkgs.sd # Intuitive find & replace CLI (sed alternative)
    pkgs.vim
    pkgs.wget
  ];

  batSettingsForHM = {
    italic-text = "always";
    map-syntax = [ ".ignore:Git Ignore" ];
    pager = "less --raw-control-chars --quit-if-one-screen --mouse";
  };

  batSettingsForNixOS = {
    italic-text = "always";
    map-syntax = [ "'.ignore:Git Ignore'" ];
    pager = "'less --raw-control-chars --quit-if-one-screen --mouse'";
  };

in
{
  # Host-only: den.default is walked at the host and at each user, so a
  # { host } aspect there would apply once per user too.
  den.schema.host.includes = [ df.base.host ];
  den.schema.user.includes = [ df.base.user ];

  df.base.host = {
    description = "Common to all machines";

    includes = [
      df.cli
      df.base.dns
      df.base.openssh
      df.base.nix-config
      df.base.security
    ];

    nixos =
      {
        pkgs,
        ...
      }:
      {
        # builtins.break, to inspect `host` in the REPL
        config = {

          environment = {

            shellAliases = {
              cat = "bat";
            };

            systemPackages = defaultPackages pkgs;

            variables = {
              PAGER = "bat";
              MANPAGER = "${pkgs.coreutils-full}/bin/env BATMAN_IS_BEING_MANPAGER=yes ${pkgs.bashNonInteractive}/bin/bash ${pkgs.bat-extras.batman}/bin/batman";
            };

          };

          programs = {
            bat = {
              enable = true;

              settings = batSettingsForNixOS;
            };
          };

        };
      };

    darwin =
      {
        pkgs,
        ...
      }:
      {
        config = {
          environment = {
            shellAliases = {
              cat = "bat";
            };

            systemPackages = defaultPackages pkgs;

            variables = {
              PAGER = "bat";
              MANPAGER = "${pkgs.coreutils-full}/bin/env BATMAN_IS_BEING_MANPAGER=yes ${pkgs.bashNonInteractive}/bin/bash ${pkgs.bat-extras.batman}/bin/batman";
            };
          };
        };
      };

  };

  df.base.user = {
    description = "Common to all homes";

    includes = [
      df.cli
    ];

    homeManager =
      { user, host }:
      { lib, ... }:
      {
        # https://github.com/BurntSushi/ripgrep/blob/master/GUIDE.md#configuration-file
        programs =
          builtins.traceVerbose
            "configuring ripgrep and bat for ${user.userName}@${host.name} as part of df.base"
            {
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

              ripgrep = {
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
      };

  };
}
