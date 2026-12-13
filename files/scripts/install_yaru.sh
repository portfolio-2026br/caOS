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

source helper.sh

# **RUN MANUAL-DEPENDABOT AND UPDATE CHECKSUM**
do_safe_get https://github.com/ubuntu/yaru/archive/refs/tags/27.04.0.zip yaru.zip

# Extrair para a pasta de trabalho
unzip -q /tmp/yaru.zip -d "/tmp"
ln -s /tmp/yaru-27.04.0 /tmp/yaru-stable
cd /tmp/yaru-stable

# Build
meson builddir
meson compile -C builddir
meson install --quiet -C builddir --destdir=myWork
