# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
_: {
  df.machines.proxmox-lxc.nixos =
    { modulesPath, ... }:
    {

      imports = [
        "${toString modulesPath}/virtualisation/proxmox-lxc.nix"
      ];

      boot.isContainer = true;

      proxmoxLXC = {
        manageNetwork = false;
        manageHostName = true;
      };

      # Suppress systemd units that don't work because of LXC
      systemd.suppressedSystemUnits = [
        "dev-mqueue.mount"
        "sys-kernel-debug.mount"
        "sys-fs-fuse-connections.mount"
      ];
    };
}
