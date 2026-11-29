# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{
  df.base.openssh = {

    nixos.services.openssh = {
      enable = true;

      settings = {
        LogLevel = "INFO";
        PermitRootLogin = "prohibit-password";
        StrictModes = true;
      };

      extraConfig = ''
        # Authentication
        LoginGraceTime 2m
        MaxAuthTries 6
        MaxSessions 10

        # Environment
        AcceptEnv COLORTERM
      '';
    };

  };
}
