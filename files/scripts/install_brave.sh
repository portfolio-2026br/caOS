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
do_safe_get https://github.com/brave/brave-browser/releases/download/v1.101.63/brave-origin-1.101.63-1.x86_64.rpm brave.rpm

# Extrai arquivos do rpm
mkdir -p /tmp/brave
cd /tmp/brave || exit 1
rpm2cpio /tmp/brave.rpm | cpio -idmv
