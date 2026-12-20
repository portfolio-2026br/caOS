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

# Limpar imagens
rm -rf /usr/share/backgrounds/bluefin
rm -rf /usr/share/backgrounds/gnome
rm -rf /usr/share/pixmaps/faces/bluefin

rm /usr/share/pixmaps/fedora-logo.png
rm /usr/share/pixmaps/fedora_logo_med.png
rm /usr/share/pixmaps/fedora-logo-small.png

# Limpar extensões
rm -rf /usr/share/gnome-shell/extensions/appindicatorsupport@rgcjonas.gmail.com
rm -rf /usr/share/gnome-shell/extensions/blur-my-shell@aunetx
rm -rf /usr/share/gnome-shell/extensions/caffeine@patapon.info
rm -rf /usr/share/gnome-shell/extensions/custom-command-list@storageb.github.com
rm -rf /usr/share/gnome-shell/extensions/fuzzy-application-search@mkhl.codeberg.page
rm -rf /usr/share/gnome-shell/extensions/gsconnect@andyholmes.github.io
rm -rf /usr/share/gnome-shell/extensions/power-status-color@projectbluefin.io
rm -rf /usr/share/gnome-shell/extensions/quicksettings-audio-devices-hider@marcinjahn.com
rm -rf /usr/share/gnome-shell/extensions/quicksettings-audio-devices-renamer@marcinjahn.com
rm -rf /usr/share/gnome-shell/extensions/syncthing-toggle@projectbluefin.io
rm -rf /usr/share/gnome-shell/extensions/tailscale-gnome-qs@tailscale-qs.github.io
rm -rf /usr/share/gnome-shell/extensions/tilingshell@ferrarodomenico.com

# Limpar aplicações
# Must die app
# -> como não sei como excluir, apagar os arquivos desktop
rm /usr/share/applications/org.gnome.Tour.desktop
rm /usr/share/applications/org.gnome.Yelp.desktop
rm /usr/share/applications/org.freedesktop.MalcontentControl.desktop
