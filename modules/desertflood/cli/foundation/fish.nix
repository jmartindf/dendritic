# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_:
let

  fish = {
    nixos =
      {
        config,
        pkgs,
        ...
      }:
      {
        environment.etc."bashrc.local".text = shellLaunchFish config pkgs;

        programs = {
          fish = {
            enable = true;
            generateCompletions = false; # Generating completions from man pages is slow and mostly unnecessary
          };
        };
      };

    darwin = { config, pkgs, ... }: {
      environment.etc."bashrc.local".text = shellLaunchFish config pkgs;
      programs.fish.enable = true;
    };

    homeManager.programs.fish = {
      enable = true;
      generateCompletions = false; # Generating completions from man pages is slow and mostly unnecessary
    };

  };

  shellLaunchFish =
    config: pkgs: # sh
    ''
      # Launch into fish, if it's not already running
      if [[ $- == *i* ]] # only for interactive shells
      then
        if [[ $(${pkgs.procps}/bin/ps -p $PPID -o ucomm= | tr -d '[:space:]') != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
        then
          shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
          exec ${config.programs.fish.package}/bin/fish $LOGIN_OPTION
        fi
      fi
    '';
in
{
  df.cli.foundation = {
    inherit fish;
  };
}
