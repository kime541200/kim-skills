#!/usr/bin/env bash

MESSAGE="${1:-}"
FIRST_LINE="${MESSAGE%%$'\n'*}"

# Ensure character (not byte) counting for UTF-8 subjects when a UTF-8 locale is available.
if [[ "${LC_ALL:-${LC_CTYPE:-${LANG:-}}}" != *[Uu][Tt][Ff]*8* ]]; then
    for loc in C.UTF-8 C.utf8 en_US.UTF-8; do
        if locale -a 2>/dev/null | grep -qx "$loc"; then
            unset LC_ALL
            export LC_CTYPE="$loc"
            break
        fi
    done
fi

PATTERN="^(feat|fix|docs|style|refactor|perf|test|chore)(\([a-zA-Z0-9._/-]+\))?!?: [^[:space:]].*$"

if [[ ${#FIRST_LINE} -le 72 && "$FIRST_LINE" =~ $PATTERN && ! "$FIRST_LINE" =~ [[:space:]]$ && ! "$FIRST_LINE" =~ \.$ ]]; then
    echo "Valid commit message format"
    exit 0
else
    echo "Invalid format. Expected: type(scope): subject"
    exit 1
fi
