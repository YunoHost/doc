#!/usr/bin/env bash
set -Eeuo pipefail
set -x

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
DOCDIR=$(dirname "$SCRIPT_DIR")

if [ -n ${DOC_WEBLATE_TOKEN:-} ]; then
curl -s https://translate.yunohost.org/api/projects/yunohost-doc/languages/ \
     -H "Authorization: Token $DOC_WEBLATE_TOKEN" \
| jq '[ .[] | select(.translated_percent >= 5.5 ) | .code ] | sort | .[]' -r \
> "$DOCDIR/i18n/LINGUAS"
else
curl -s https://translate.yunohost.org/api/projects/yunohost-doc/languages/ \
| jq '[ .[] | select(.translated_percent >= 5.5 ) | .code ] | sort | .[]' -r \
> "$DOCDIR/i18n/LINGUAS"
fi
