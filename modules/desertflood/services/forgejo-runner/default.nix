# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_: {

  df.services.forgejo-runner.nixos =
    { config, ... }:
    let
      nixOScfg = config;
    in
    {

      age.secrets.forgejo-runner-token = {
        rekeyFile = ./forgejo-runner-token.env.age;
      };

      services.forgejo-runner.instances.default = {
        enable = true;

        settings.server.connections.default = {
          url = "https://git.desertflood.com";
          uuid = "55ab6faf-c452-411c-946d-6af909a91332";
        };

        secrets.server.connections.default.token_url = nixOScfg.age.secrets.forgejo-runner-token.path;

        settings.runner.labels = [
          # provide a debian base with nodejs for actions
          "debian-latest:docker://node:24-trixie"

          # fake the ubuntu name, because node provides no ubuntu builds
          "ubuntu-latest:docker://node:24-trixie"

          # mimic the GitHub runners
          # should be compatible with most actions while remaining relatively small
          "ubuntu-22.04:docker://ghcr.io/catthehacker/ubuntu:act-22.04"
        ];
      };

      # Split into a `podman` capability, later

      # virtualisation.podman = {
      #   enable = true;
      #
      #   defaultNetwork.settings = {
      #     dns_enabled = true;
      #     ipv6_enabled = true;
      #   };
      # };
      #
      # networking.firewall.interfaces."podman*".allowedUDPPorts = [ 53 ];
    };
}
