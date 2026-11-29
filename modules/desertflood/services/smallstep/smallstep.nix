# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_: {
  df.services.smallstep = {

    nixos =
      { host, pkgs, ... }:
      let
        cacert = pkgs.fetchurl host.desertflood.step-ca.rootCert;

        step-defaults = pkgs.writeText "step-ca-defaults.json" (
          builtins.toJSON {
            ca-url = host.desertflood.step-ca.url;
            inherit (host.desertflood.step-ca) fingerprint;
            root = "${cacert}";
          }
        );
      in
      {

        security.pki.certificateFiles = [ cacert ];

        environment =
          let
            steppath = "step-ca";
          in
          {
            systemPackages = [
              pkgs.step-cli
            ];

            etc = {
              "${steppath}/certs/root_ca.crt".source = cacert;
              "${steppath}/config/defaults.json".source = step-defaults;
            };

            variables = {
              STEPPATH = "/etc/${steppath}";
            };
          };
      };
  };
}
