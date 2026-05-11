# ph-content-setup

One-click installer for Property Hub's [ph-content](https://github.com/robdix/ph-content) repo.

This repo exists so non-technical editors can download a single file and get set up without needing to clone anything by hand.

## For editors

Download the latest installer here:

**[Download ph-content-setup.zip](https://github.com/jackph-n8n/ph-content-setup/releases/latest/download/ph-content-setup.zip)**

macOS will auto-unzip it. Inside you'll find `ph-content-setup.command` (the installer) and `READ-ME-FIRST.txt` (instructions). Read the txt file before double-clicking the .command — macOS blocks unsigned downloaded scripts and you need to unblock it once via System Settings.

> **Why a .zip and not the .command directly?** GitHub Releases strips Unix executable permissions from raw file downloads, which makes the .command fail with a "you do not have appropriate access privileges" error. The zip format preserves permissions, so the unzipped file is ready to run.

## What's in this repo

- `ph-content-setup.command` — the installer. Double-clickable on macOS.
- `READ-ME-FIRST.txt` — plain-text instructions that ship alongside the installer.
- `README.md` — this file.

## What the installer does

1. Installs Apple's Command Line Developer Tools if they aren't already (popup).
2. Clones the private `ph-content` repo into `~/ph-content` (or a path the user chooses).
3. Runs `ph-content/scripts/setup-editor.sh`, which installs a launchd job that pulls the repo hourly.
4. Opens the Claude Desktop download page if Claude isn't installed.
5. Opens the `ph-content` folder in Finder so the user can point Claude Code at it.

Safe to re-run.

## Updating the installer

The canonical source for both files lives in the main repo under `ph-content/scripts/`. When that changes, copy the updated files here, commit, and cut a new release:

```bash
cp ../ph-content/scripts/ph-content-setup.command .
cp ../ph-content/scripts/READ-ME-FIRST.txt .
chmod +x ph-content-setup.command
rm -f ph-content-setup.zip
zip ph-content-setup.zip ph-content-setup.command READ-ME-FIRST.txt
git add -A && git commit -m "Sync installer from ph-content"
git push
gh release create vX.Y.Z ph-content-setup.zip --generate-notes
```

The `chmod +x` and re-zip steps are important — the zip is what preserves the executable bit when editors download it. The `latest/download` URL always points to the newest release, so you never have to update the download link in Slack/email.
