# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_: {
  df.server = { host, ... }: {
    nixos =
      _:
      let
        inherit (host.desertflood) defaultUser;
      in
      {
        users.users.${host.desertflood.globals.adminUsername} = {
          isNormalUser = true;
          extraGroups = [ "wheel" ];
          openssh.authorizedKeys.keys = defaultUser.authorizedKeys;
        };
        nix.settings.trusted-users = [ host.desertflood.globals.adminUsername ];
      };
  };
}
