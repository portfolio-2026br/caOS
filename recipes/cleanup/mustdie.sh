#!/usr/bin/env bash

# ################################################################################
#  Copyright (c) 2026  Claudio André <portfolio-2026br at claudioandre.slmail.me>
#
# This program comes with ABSOLUTELY NO WARRANTY; express or implied.
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, as expressed in version 2, seen at
# https://www.gnu.org/licenses/gpl-2.0.html
# ################################################################################
# More info at https://github.com/portfolio-2026br/caOS

set -euo pipefail

# ### Apenas recursos sendo usados ou necessários devem permanecer instalados

# --------------------------------------------------------------------------------
# O flatpak veio configurado de forma muito estranha de upstream
# Apagar TUDO e avaliar
# --------------------------------------------------------------------------------

# Resíduos ou aplicações consideradas nocivas
# Eu quero remover isto do ambiente de build (não do ambiente final)
rm -rf /var/lib/fedora-third-party
rm -rf /var/lib/flatpak
rm -rf /var/lib/malcontent-timerd
rm -rf /var/lib/malcontent-webd
rm -rf /var/lib/openvpn
rm -rf /var/lib/passim
rm -rf /var/lib/snapd
# ----
rm -rf /var/lib/dnf
rm -rf /var/lib/games
rm -rf /var/lib/gnome-remote-desktop
rm -rf /var/lib/rpm
rm -rf /var/lib/samba
rm -rf /var/lib/tailscale

# Must die app: CUPS
# Must die app: distrobox
# Must die app: samba
# Must die app: snap (RIP)
# Must die app: tailscale
# Must die app: vim (RIP)

# useless (to me): cosing
# useless (to me): gum
# useless (to me): incus
# useless (to me): syncthing
# useless (to me): uwelcome
