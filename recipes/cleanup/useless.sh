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

# Remover locales que ocupam muuuito espaço
echo "### REMOVED Locales ############################################################"
find /usr/lib/locale -mindepth 1 -type d -maxdepth 1 ! -name 'pt_BR' ! -name 'pt_BR.utf8' ! -name 'pt' ! -name 'en' ! -name 'en_US' ! -name 'C.utf8' -print
find /usr/share/locale -mindepth 1 -type d -maxdepth 1 ! -name 'pt_BR' ! -name 'pt' ! -name 'en' ! -name 'en_US' ! -name 'C.utf8' -print

find /usr/lib/locale -mindepth 1 -type d -maxdepth 1 ! -name 'pt_BR' ! -name 'pt_BR.utf8' ! -name 'pt' ! -name 'en' ! -name 'en_US' ! -name 'C.utf8'   -exec rm -rf -- {} +
find /usr/share/locale -mindepth 1 -type d -maxdepth 1 ! -name 'pt_BR' ! -name 'pt' ! -name 'en' ! -name 'en_US' ! -name 'C.utf8' -exec rm -rf -- {} +

# Conforme vemos em https://lists.centos.org/pipermail/centos/2017-October/341338.html
# Este é um hack horrível, mas necessário. Mundo Linux ainda não entende nada sobre organização
rm /usr/share/dbus-1/services/org.a11y.Bus.service
