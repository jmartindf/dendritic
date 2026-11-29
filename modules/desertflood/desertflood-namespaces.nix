# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{ inputs, ... }:
{
  imports = [
    # create local `df` namespace. false: not flake exposed
    (inputs.den.namespace "df" false)
    # create shareable `dux` namespace (df/ux in the tradition of Apple’s A/UX). true: flake exposed
    # disable until I actually have something to share
    # (inputs.den.namespace "dux" true)
  ];
}
