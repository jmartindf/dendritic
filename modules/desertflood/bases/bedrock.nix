# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{
  den,
  df,
  lib,
  ...
}:
let
  myTimezone = "America/Phoenix";
  myLocale = "en_US.UTF-8";
in
{

  den = {

    # Host-only: den.default is walked at the host and at each user, so a
    # { host } aspect there would apply once per user too. Instead, include
    # at the host level and at the user level. The user level won't re-walk
    # the host classes
    schema.host.includes = [ df.base ];
    schema.user.includes = [ df.base ];

    default = {

      includes = [
        df.lix
        df.nixpkgs
        df.agenix
        # define users at OS and Home levels.
        den.batteries.define-user
        # enable specific unfree packages
        (den.batteries.unfree [
          "1password-cli"
          "sftpgo"
        ])
      ];

      darwin = {
        system.stateVersion = 5;
        time.timeZone = myTimezone;
      };

      nixos = {
        system.stateVersion = "25.05";
        time.timeZone = myTimezone;
        i18n.defaultLocale = myLocale;
      };

      homeManager =
        { pkgs, ... }:
        let
          inherit (pkgs.stdenv.hostPlatform) isDarwin;
        in
        {
          home.stateVersion = "23.11";
          targets.darwin.defaults.NSGlobalDomain.AppleLocale = lib.mkIf isDarwin myLocale;
        };
    };
  };

}
