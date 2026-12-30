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

if [[ -z "${OS_DEPS_INSTALLED:-}" ]]; then
	source environment.sh
fi
export OS_DEPS_INSTALLED=Yes

function do_safe_get() {
	FILE_URL="$1"
	NAME="$2"
	SAVE_AS="/tmp/$2"
	FILE_BASENAME=$(basename "$FILE_URL")
	URL_LOCATION=$(dirname "$FILE_URL")

	if [[ $# -eq 2 ]]; then
		echo "-----------------------------------------------------------"
		wget "$FILE_URL" -O "$SAVE_AS"
		echo "-----------------------------------------------------------"
	fi
	echo "Validating $FILE_BASENAME: [$SAVE_AS]"
	echo "- from $URL_LOCATION;"
	CHECKSUM_VALUE=$(grep "$NAME" requirements.hash | cut -d' ' -f1)
	echo "- expecting: $CHECKSUM_VALUE;"

	# Validate data
	echo "$CHECKSUM_VALUE  $SAVE_AS" | sha256sum -c -
	RETURN_VALUE=$?
	echo "-----------------------------------------------------------"

	if [[ RETURN_VALUE -ne 0 ]]; then
		exit 1
	fi
}

# Esta é uma estratégia muito agressiva e pouco recomendável. Contudo, se upstream
# ofertar um método melhor, basta substituir.
#
# E não há outro método para se chegar ao objetivo. Eu olhei em muitos lugares!
# Nada sugere que no curto prazo upstream irá criar alguma lista de pacotes. Algo como:
# $ rpm -ql lista os arquivos instalados por um pacote.
function _remove_pacote() {
	PACOTE="$1"
	LOCAL="$2"

	# Estratégia muito agressiva
	REMOVER=$(find "$LOCAL" -iname "$PACOTE*" 2> /dev/null)
	echo "I -----------------------------------------------------------"

	for item in $REMOVER; do
		echo "Remover: $item"

		if [[ -f "$item" ]]; then
			rm -- "$item"
		elif [[ -d "$item" ]]; then
			rm -r -- "$item"
		else
			echo "Não existe ou não é arquivo regular nem diretório: $item"
		fi
	done
	echo "F -----------------------------------------------------------"
}

function do_remove_pacote() {
	_remove_pacote "$1" "/usr"
	_remove_pacote "$1" "/etc"
}

function do_remove_pacote_2() {
	rm -f /usr/bin/samba*
	rm -rf /usr/libexec/samba
	_remove_pacote "$1" "/etc"
}
