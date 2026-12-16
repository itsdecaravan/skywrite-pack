#!/bin/sh
# SkyWrite auto-update. PufferPanel runs this before every start.
# Syncs server mods/configs from GitHub. Never blocks startup: if anything
# fails, the server starts with the files it already has.

PACK_URL="https://raw.githubusercontent.com/itsdecaravan/skywrite-pack/main/pack.toml"
JAR="packwiz-installer-bootstrap.jar"
JAR_URL="https://github.com/packwiz/packwiz-installer-bootstrap/releases/latest/download/packwiz-installer-bootstrap.jar"

if [ ! -s "$JAR" ]; then
  echo "[SkyWrite] Downloading packwiz installer..."
  curl -fsSL -o "$JAR" "$JAR_URL" 2>/dev/null || wget -q -O "$JAR" "$JAR_URL" || rm -f "$JAR"
fi

JAVA=java21
command -v "$JAVA" >/dev/null 2>&1 || JAVA=java

echo "[SkyWrite] Checking for modpack updates..."
if [ -s "$JAR" ] && "$JAVA" -jar "$JAR" -g -s server "$PACK_URL"; then
  echo "[SkyWrite] Modpack is up to date."
else
  echo "[SkyWrite] Update check failed - starting with current files."
fi
exit 0
