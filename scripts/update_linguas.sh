#!/usr/bin/env bash
set -Eeuo pipefail
set -x

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
DOCDIR=$(dirname "$SCRIPT_DIR")

if languages=$(curl -fs https://translate.yunohost.org/api/projects/yunohost-doc/languages/); then
    echo "$languages" | jq '[ .[] | select(.translated_percent >= 5.5 ) | .code ] | sort | .[]' -r \
        > "$DOCDIR/i18n/LINGUAS"
else
    echo "WARN: could not query translated languages, keeping previous LINGUAS file"
fi
