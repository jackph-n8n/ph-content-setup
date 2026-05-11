#!/bin/bash
# Double-click this file in Finder to set up ph-content on your Mac.
#
# What it does:
#   1. Clones the ph-content repo (or pulls latest if you already have it)
#   2. Installs an hourly background job that keeps the repo in sync
#   3. Checks whether Claude Desktop is installed and opens the download page if not
#   4. Opens the repo folder in Finder so you can find it later
#
# Safe to run multiple times.

set -e

REPO_URL="https://github.com/robdix/ph-content.git"
DEFAULT_LOCATION="$HOME/ph-content"
CLAUDE_APP="/Applications/Claude.app"
CLAUDE_DOWNLOAD_URL="https://claude.com/download"

print_header() {
  echo ""
  echo "============================================"
  echo "  $1"
  echo "============================================"
  echo ""
}

print_header "ph-content first-time setup"

# 1. Make sure Apple's command line tools (git, etc.) are installed.
if ! xcode-select -p >/dev/null 2>&1; then
  echo "Apple's Command Line Developer Tools aren't installed yet."
  echo "A popup will appear in a moment — click 'Install' and wait for it"
  echo "to finish (a few minutes). Then double-click this file again."
  echo ""
  xcode-select --install >/dev/null 2>&1 || true
  read -n 1 -s -r -p "Press any key to close this window..."
  echo ""
  exit 0
fi

# 2. Pick install location
read -r -p "Where should I put the repo? [$DEFAULT_LOCATION]: " LOCATION
LOCATION="${LOCATION:-$DEFAULT_LOCATION}"

# 3. Clone or update
if [ -d "$LOCATION/.git" ]; then
  echo ""
  echo "Repo already exists at $LOCATION — pulling latest..."
  git -C "$LOCATION" pull --ff-only
elif [ -e "$LOCATION" ]; then
  echo ""
  echo "Something already exists at $LOCATION but it's not a ph-content repo."
  echo "Move or rename it, then run this setup again."
  echo ""
  read -n 1 -s -r -p "Press any key to close this window..."
  echo ""
  exit 1
else
  echo ""
  echo "Cloning into $LOCATION..."
  if ! git clone "$REPO_URL" "$LOCATION"; then
    echo ""
    echo "Clone failed. The most likely causes:"
    echo "  • You don't have access to the ph-content GitHub repo yet."
    echo "    Ask Jack or Rob to add your GitHub account."
    echo "  • You haven't signed in to GitHub on this Mac."
    echo "    Easiest fix: install GitHub Desktop (https://desktop.github.com),"
    echo "    sign in once, then run this setup again."
    echo ""
    read -n 1 -s -r -p "Press any key to close this window..."
    echo ""
    exit 1
  fi
fi

# 4. Install the launchd background pull
echo ""
echo "Installing the hourly auto-update job..."
"$LOCATION/scripts/setup-editor.sh"

# 5. Check Claude Desktop
echo ""
if [ -d "$CLAUDE_APP" ]; then
  echo "Claude Desktop is installed."
else
  echo "Claude Desktop is NOT installed."
  echo "Opening the download page in your browser..."
  open "$CLAUDE_DOWNLOAD_URL"
fi

# 6. Open the repo folder in Finder
open "$LOCATION"

# 7. Final instructions
print_header "Done!"
echo "Next steps:"
echo ""
echo "  1. Open Claude Desktop (if you just installed it, launch it now)."
echo "  2. Click the Code tab, then 'Open Folder'."
echo "  3. Choose the ph-content folder that just opened in Finder."
echo ""
echo "From then on, every time you open Claude Code in that folder it will"
echo "pull the latest skills and context automatically."
echo ""
read -n 1 -s -r -p "Press any key to close this window..."
echo ""
