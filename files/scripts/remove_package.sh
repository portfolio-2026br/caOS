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

export OS_DEPS_INSTALLED=Yes
source helper.sh

# Must die because unused
do_remove_pacote bluefin-help
do_remove_pacote distrobox
do_remove_pacote gnome-tour
do_remove_pacote malcontent
do_remove_pacote orca
do_remove_pacote rygel
do_remove_pacote tailscale
do_remove_pacote uwelcome
do_remove_pacote yelp

do_remove_pacote cosign
do_remove_pacote gum
do_remove_pacote syncthing
do_remove_pacote umotd

# Must die apps (RIP)
do_remove_pacote cups
do_remove_pacote gnome-remote-desktop
do_remove_pacote_2 samba # Há dependências, não remover libs [1].
do_remove_pacote smbc
do_remove_pacote smbd
do_remove_pacote vim

# Resíduos
do_remove_pacote org.freedesktop.MalcontentControl
do_remove_pacote org.gnome.Tour
do_remove_pacote org.gnome.Yelp
do_remove_pacote org.projectbluefin.dakota.TailscaleSetup
do_remove_pacote gvfs-gphoto2-volume-monitor
do_remove_pacote systemd-nsresourced

# Não faz parte de ambiente desktop padrão
do_remove_pacote gnome-shell-test-tool
do_remove_pacote gprof
do_remove_pacote gtester
do_remove_pacote passim
do_remove_pacote_2 protoc
do_remove_pacote vmware
do_remove_pacote ydotool

function do_remove_a11y() {
	# Conforme vemos em https://lists.centos.org/pipermail/centos/2017-October/341338.html
	# Este é um hack horrível, mas necessário. Mundo Linux não é bom em manter organizado
	rm /usr/share/dbus-1/services/org.a11y.Bus.service
}

function do_remove_firmware() {
	# ##########################################################################
	# Almost all of it is Qualcomm ARM SoC firmware
	# https://github.com/projectbluefin/dakota/issues/1973
	rm -rf /usr/lib/firmware/qcom/

	# Se embarcou no trem, coragem!
	rm -rf /usr/lib/firmware/arm
	rm -rf /usr/lib/firmware/dell
	rm -rf /usr/lib/firmware/HP
	rm -rf /usr/lib/firmware/LENOVO
	rm -rf /usr/lib/firmware/nvidia
	rm -rf /usr/lib/firmware/yamaha
}

function do_remove_locales() {
	# Remover locales que ocupam muuuito espaço
	echo "### REMOVED Locales ############################################################"
	find /usr/lib/locale -mindepth 1 -type d -maxdepth 1 ! -name 'pt_BR' ! -name 'pt_BR.utf8' ! -name 'pt' ! -name 'en' ! -name 'en_US' ! -name 'C.utf8' -print
	find /usr/share/locale -mindepth 1 -type d -maxdepth 1 ! -name 'pt_BR' ! -name 'pt' ! -name 'en' ! -name 'en_US' ! -name 'C.utf8' -print

	find /usr/lib/locale -mindepth 1 -type d -maxdepth 1 ! -name 'pt_BR' ! -name 'pt_BR.utf8' ! -name 'pt' ! -name 'en' ! -name 'en_US' ! -name 'C.utf8'   -exec rm -rf -- {} +
	find /usr/share/locale -mindepth 1 -type d -maxdepth 1 ! -name 'pt_BR' ! -name 'pt' ! -name 'en' ! -name 'en_US' ! -name 'C.utf8' -exec rm -rf -- {} +
}

function do_remove_utah() {
	# ##########################################################################
	# Binários descartados no Utah
	rm /usr/bin/analyze
	rm /usr/bin/bdftruncate
	rm /usr/bin/bscalc
	rm /usr/bin/bzfless
	rm /usr/bin/cd-convert
	rm /usr/bin/chardetect
	rm /usr/bin/chezdav
	rm /usr/bin/chkcon
	rm /usr/bin/cllayerinfo
	rm /usr/bin/cvt
	rm /usr/bin/cxpm
	rm /usr/bin/econftool
	rm /usr/bin/fastbase64
	rm /usr/bin/fastbase64.coreutils
	rm /usr/bin/gc
	rm /usr/bin/gentest
	rm /usr/bin/import_interpolation
	rm /usr/bin/isotest
	rm /usr/bin/lvm-cache-stats
	rm /usr/bin/mako-render
	rm /usr/bin/manette-test

	rm /usr/bin/pa-info
	rm /usr/bin/pcf2vpnc
	rm /usr/bin/playout
	rm /usr/bin/proxy
	rm /usr/bin/rpcgen
	rm /usr/bin/ssccli
	rm /usr/bin/substrings.pl
	rm /usr/bin/sutf
	rm /usr/bin/ucs2any
	rm /usr/bin/vfat-resize
	rm /usr/bin/volume_key
	rm /usr/bin/yuvconvert
}

# ### Apenas recursos sendo usados ou necessários devem permanecer instalados
do_remove_a11y
do_remove_locales
do_remove_firmware
do_remove_utah

# Bibliotecas removidas do Utah.
# Tenho dúvidas sobre o que é necessário e o que NÃO É pois está dentro dos flatpaks
# Manter:
# - seccomp e SELinux
# do_remove_pacote libbluray # Tipo de coisa que eu quero que morra, mas, exige compilação sem isto.
do_remove_pacote libgphoto2
do_remove_pacote libgsf
do_remove_pacote libgxps
do_remove_pacote libmtp
do_remove_pacote libnfs
do_remove_pacote libpaper
do_remove_pacote libpcap
do_remove_pacote libpinyin
do_remove_pacote librime
do_remove_pacote libsepol
do_remove_pacote libvpx

# [1] December 21, 2026
#     Samba Discloses 15 Vulnerabilities Enabling Domain Takeover, RCE and Credential Theft
#
# Samba is the modern-day equivalent of Adobe Flash.
# Samba MUST DIE!
