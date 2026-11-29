# CometOS Test Hub

A small local preview server and one-way GitHub sync tool for CometOS. It uses only Python's standard library.

## Start it

1. Extract this folder somewhere convenient.
2. Open `start-hub.bat` in Notepad and set `PROJECT` to the folder that directly contains your CometOS `index.html`.
3. Double-click `start-hub.bat`.
4. Open http://127.0.0.1:8765/ in your browser.

## Sync from GitHub

The dashboard's **Sync from GitHub** button downloads the latest archive from:

- Repository: https://github.com/Dnl24x/CometOS-Desktop
- Branch: `main`

It copies repository files into your local CometOS project folder. Files with matching names are backed up under `.sync-backups` inside the Test Hub folder before being replaced. Files that exist only in your local folder are not deleted.

**Important:** Sync is one-way (GitHub to your PC). It does not upload local edits to GitHub. If you have local changes you want to keep, commit/push them first or make a separate copy before syncing.

## Preview and export

Save files in your editor and press **Refresh preview**. Use **Export current project ZIP** if you need to share a snapshot manually.

## Privacy

The server listens only on `127.0.0.1`, so it is accessible from this PC only. Sync downloads the public GitHub archive directly from GitHub. No local project files are uploaded automatically.
