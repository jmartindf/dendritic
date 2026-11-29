# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_:
let
  lazydocker = {

    nixos =
      { pkgs, ... }:
      {
        config.environment.systemPackages =
          (builtins.traceVerbose "df.cli.tools.docker.lazydocker nixos active")
            [
              pkgs.lazydocker
            ];
      };

    homeManager.config.programs.lazydocker =
      builtins.traceVerbose "df.cli.tools.docker.lazydocker homeManager active"
        {
          enable = true;

          settings.customCommands.containers = [
            {
              name = "shell";
              attach = true;
              command = "docker exec -it {{ .Container.ID }} /bin/sh";
            }
          ];
        };
  };
in
{
  df.cli.tools.docker = {
    inherit lazydocker;
  };
}
