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

do_safe_get https://raw.githubusercontent.com/diogopessoa/my-packages-lists/main/silverblue/office_fonts.zip msfonts.zip

# Extrai arquivos do zip
mkdir -p /tmp/msfonts
cd /tmp/msfonts || exit 1
unzip -o /tmp/msfonts.zip "*.ttf" "*.TTF" -d /tmp/msfonts/TTF
