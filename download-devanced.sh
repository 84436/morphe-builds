#!/bin/bash

function aria() {
  aria2c --continue --async-dns=false --max-connection-per-server=16 --split=16 --max-tries=3 "$@"
}

echo "Fetching URL for De-Vanced Patch Bundle..."
patch_bundle_url=$(
  curl -sL "https://github.com/RookieEnough/De-Vanced/raw/refs/heads/main/patches-bundle.json" |\
  jq -r '.download_url'
)

echo "Fetching URL for De-Vanced Patch List..."
patch_list_url="https://github.com/RookieEnough/De-Vanced/raw/refs/heads/main/patches-list.json"

aria -o devanced.mpp "$patch_bundle_url"
aria -o devanced.json "$patch_list_url"
