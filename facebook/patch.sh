#!/bin/bash

APP_NAME="Facebook"
APP_VERSION="580.0.0.51.74"

PATCHES=(
  "AMOLED dark theme" # Makes Facebook's native dark themes use pure-black AMOLED surfaces.
  "Clean Home feed" # Hides Home Reels panels, the Stories tray, and exact recommendation feed units.
  "De-Vanced Settings" # Adds De-Vanced controls to Facebook Profile Settings.
  "Disable all ads" # Blocks Facebook sponsored feed units, Stories ads, Reels ads, Marketplace ads, and Instant Games/Audience Network ads.
  "Disable analytics and telemetry" # Blocks Facebook Analytics2, Falco, Papaya, QPL, XAnalytics, crash/trace uploads, and attribution trackers.
  "Disable auto refresh" # Keeps the current feed position when you return to Facebook within ten minutes.
  "Download Media" # Adds a native-styled Download media action to Facebook Reels and Stories menus.
  "Facebook signature compatibility" # Keeps Facebook first-party navigation working after signing with the established De-Vanced key.
  "Media quality controls" # Applies De-Vanced resolution choices to Facebook Reels and video Stories.
  "Messenger install compatibility" # Namespaces Facebook's shared signature permissions so official Messenger installs beside a re-signed Facebook build.
  "Optimize Facebook" # Suppresses explicit GC stalls, trims extension caches under memory pressure, and reduces render-time reflection.
  # "Material You theme" # Tints Facebook's dark theme with the phone's wallpaper palette.
  # "Open Marketplace on launch" # Opens Marketplace when Facebook is started from its launcher icon.
  # "Picture-in-picture" # Extends Facebook picture-in-picture to every supported video surface.
  # "Reels 2x speed" # Adds hold-to-speed and slide-to-lock gestures for Shorts.
)

THIS=$(realpath "$(dirname "$0")")
"$THIS/../patch-with-devanced.sh" "$THIS" "$APP_NAME" "$APP_VERSION" "${PATCHES[@]}"
