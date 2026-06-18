#!/usr/bin/env bash
# Скачать все посты публичного аккаунта Instagram (Linux/macOS).
#
# Использование:
#   ./grab.sh <username>                 # cookies из cookies.txt
#   ./grab.sh <username> firefox         # cookies прямо из браузера
#
# Примеры:
#   ./grab.sh nasa
#   ./grab.sh https://www.instagram.com/nasa/ chrome
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Использование: ./grab.sh <username> [browser]"
    exit 1
fi

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
conf="$root/gallery-dl.conf"
export PYTHONUTF8=1

# Достаём чистый username из ссылки или @handle
raw="${1#@}"
raw="${raw%/}"
user="${raw##*/}"
browser="${2:-}"

args=(--config "$conf")
if [ -n "$browser" ]; then
    args+=(--cookies-from-browser "$browser")
elif [ ! -f "$root/cookies.txt" ]; then
    echo "Нет cookies.txt и не указан браузер."
    echo "Создай cookies.txt (см. README) или запусти: ./grab.sh $user firefox"
    exit 1
fi

python -m gallery_dl "${args[@]}" "https://www.instagram.com/$user/"
