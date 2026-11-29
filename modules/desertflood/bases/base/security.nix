# SPDX-FileCopyrightText: 2025–2026 Joe Martin <joe@desertflood.com>
# SPDX-License-Identifier: BlueOak-1.0.0
{
  df.base.security = {

    nixos.security = {

      sudo = {
        wheelNeedsPassword = false;
        keepTerminfo = true;
        extraConfig = ''
          # "sudo scp" or "sudo rsync" should be able to use your SSH agent.
          Defaults:%sudo env_keep += "SSH_AGENT_PID SSH_AUTH_SOCK SSH_CONNECTION SSH_CLIENT SSH_TTY"

          # Ditto for GPG agent
          Defaults:%sudo env_keep += "GPG_AGENT_INFO"

          # Per-user preferences; root won't have sensible values for them.
          Defaults:%sudo env_keep += "EMAIL DEBEMAIL DEBFULLNAME"
          Defaults:%sudo env_keep += "GIT_AUTHOR_* GIT_COMMITTER_*"

          # This allows running arbitrary commands, but so does ALL, and it means
          # different sudoers have their choice of editor respected.
          Defaults:%sudo env_keep += "EDITOR"

          # Completely harmless preservation of color preferences.
          Defaults:%sudo env_keep += "GREP_COLOR COLORTERM"
        '';
      };

      pam = {
        sshAgentAuth.enable = true;

        services = {
          su.enable = true;
          su.sshAgentAuth = true;
          sudo.enable = true;
          sudo.sshAgentAuth = true;
          sudo-i.enable = true;
          sudo-i.sshAgentAuth = true;
        };
      };

    };

  };
}
