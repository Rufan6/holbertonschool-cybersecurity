#!/bin/bash
xargs -d '\n' -I{} sh -c 'if id "$1" >/dev/null 2>&1; then usermod -L "$1" && echo "User $1 locked"; else echo "User $1 not found"; fi' _ {} < "$1"
