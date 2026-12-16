# SkyWrite modpack (auto-updating)

Minecraft 1.21.1 · NeoForge 21.1.265

This repo is the SkyWrite pack in [packwiz](https://packwiz.infra.link/) format.
Launchers and the server read it on every start and download any changes.

Pack URL:

```
https://raw.githubusercontent.com/itsdecaravan/skywrite-pack/main/pack.toml
```

## Players: auto-updating install (Prism Launcher)

1. In Prism, create a new instance: Minecraft **1.21.1**, loader **NeoForge 21.1.265**.
2. Download [packwiz-installer-bootstrap.jar](https://github.com/packwiz/packwiz-installer-bootstrap/releases/latest/download/packwiz-installer-bootstrap.jar)
   and put it in the instance's `minecraft` folder (right-click instance → Folder).
3. Right-click the instance → **Edit** → **Settings** → **Custom commands** → tick it, and set
   **Pre-launch command** to:

   ```
   "$INST_JAVA" -jar packwiz-installer-bootstrap.jar https://raw.githubusercontent.com/itsdecaravan/skywrite-pack/main/pack.toml
   ```

4. Press **Launch**. The first start downloads every mod; after that, only changes.

CurseForge app players: keep using the CurseForge version and press **Update** when a new one is out.

## Server

[`server/update.sh`](server/update.sh) runs as a PufferPanel pre-start step: it syncs mods and configs from this repo, then PufferPanel starts NeoForge as usual. If the update fails, the server still starts.

## Releasing a new version (for the pack owner)

```
cd skywrite-pack
..\tools\packwiz\packwiz.exe curseforge add <mod-slug-or-url>   # add a mod
..\tools\packwiz\packwiz.exe remove <mod-name>                  # remove a mod
..\tools\packwiz\packwiz.exe update --all                       # update mods
```

Edit `version` in `pack.toml`, run `packwiz refresh`, test locally, then commit and push.
Everyone gets the update on their next launch / server restart.

To make the CurseForge upload zip: `packwiz curseforge export`.
