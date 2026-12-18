#!/usr/bin/env bash
set -euo pipefail

if ! updates_arch=$(checkupdates 2> /dev/null | wc -l ); then
    updates_arch=0
fi

if ! updates_aur=$(paru -Qum 2> /dev/null | wc -l); then
    updates_aur=0
fi

re='^[0-9]+$'
if ! [[ $updates_arch =~ $re ]] ; then
   exit 1
fi

if ! [[ $updates_aur =~ $re ]] ; then
   exit 1
fi

echo "P:$updates_arch A:$updates_aur"
