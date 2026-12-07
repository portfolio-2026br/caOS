# Executar estes comandos APÓS a instalação do OS
# Ajustes finos feitos na conta de usuário e em configuração pós instalação

### Configurar parâmetros do kernel ############################################
# Isto corrige o problema que impede o boot com animação gráfica
rpm-ostree kargs --delete-if-present=console=tty0 --delete-if-present=console=ttyS0 \
    --append-if-missing=rhgb --append-if-missing=quiet

# Usar Yaru como tema ##########################################################
gsettings set org.gnome.desktop.interface icon-theme 'Yaru'
gsettings set org.gnome.desktop.interface cursor-theme 'Yaru'

# Ajustes gerais ###############################################################
gsettings set org.gnome.desktop.wm.preferences button-layout ':minimize,maximize,close'
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.background picture-uri 'file:///usr/share/backgrounds/caOS/Muralha.jpg'
gsettings set org.gnome.desktop.background picture-uri-dark "file:///usr/share/backgrounds/caOS/Muralha.jpg"

# Desabilitar parte do inferno multicast #######################################
# gvfs starts wsdd, which then opens port *. Pacote não pode ser removido.
gsettings set org.gnome.system.wsdd display-mode 'disabled'

# Execução solicitada pelo Mission Center ######################################
# Eu mesmo NÃO permiti a execução (NÃO estou usando e funciona tudo ou quase)
# - NÃO gostei do uso de setcap
# - não sei ainda se posso configurar isto para rodar no build da imagem
# - ou se isto depende do hardware da máquina destino
####################### Script missioncenter-magpie-setup ######################
#!/bin/bash

if ! [ "$USER" = "root" ]; then echo "You need to be root to run this script." 1>&2; exit 1; fi

powercap_file="/etc/udev/rules.d/99-powercap.rules"

nethogs=$(which nethogs 2>/dev/null) || echo "Nethogs not found! Please install." 1>&2
which sensors-detect 2>&1 >/dev/null || echo "sensors-detect not found! Please install lm-sensors." 1>&2

if ! [ "$1" = "--revert" ]; then
	setcap "cap_net_admin,cap_net_raw,cap_dac_read_search,cap_sys_ptrace+pe" "$nethogs"

	echo 'SUBSYSTEM=="powercap", KERNEL=="intel-rapl*", RUN+="/usr/bin/chmod a+r /sys/%p/energy_uj"' | tee "$powercap_file"
	udevadm control --reload-rules
	udevadm trigger --subsystem-match=powercap

	sensors-detect --auto
else
	setcap -r "$nethogs"

	rm -f $powercap_file
fi
