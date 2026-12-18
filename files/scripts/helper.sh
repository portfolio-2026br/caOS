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
