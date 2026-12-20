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
# O flatpak veio configurado de forma muito estranha
# Apagar TUDO tornou o problema gerenciável
# --------------------------------------------------------------------------------

# Limpar flatpak
rm -rf /usr/share/flatpak/preinstall.d
