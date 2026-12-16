#!/bin/sh
# SkyWrite server start script with auto-update.
# Put this file and packwiz-installer-bootstrap.jar in the server folder
# (next to run.sh), then set PufferPanel's start command to: sh start.sh
#
# On every start it syncs mods and configs from GitHub, then starts NeoForge.
# Client-only mods (Sodium, Iris, etc.) are skipped automatically.

PACK_URL="https://raw.githubusercontent.com/itsdecaravan/skywrite-pack/main/pack.toml"

echo "[SkyWrite] Checking for modpack updates..."
if java -jar packwiz-installer-bootstrap.jar -g -s server "$PACK_URL"; then
  echo "[SkyWrite] Modpack is up to date."
else
  echo "[SkyWrite] Update check failed - starting with the current files."
fi

exec sh run.sh nogui
