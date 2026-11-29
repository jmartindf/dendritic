# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_:
let
  builderKeys = {
    psyche.publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPEkx1va9u4AsbUJl0Oc12wVu3Jn0JkuVFSZdfXRXdqQ root@psyche";
  };
in
{
  den.schema.conf.desertflood.builderKeys = { inherit builderKeys; };
}
