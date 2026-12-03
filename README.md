# Website Test Hub

A local preview dashboard and one-way GitHub sync tool for the Desktop project. It uses only Python's standard library.

## Start it

1. Download this repository and extract it somewhere convenient.
2. Put a `main` checkout of the Desktop repository in a folder named `Desktop` next to the Hub, or have the intended project folder path ready.
3. Double-click `start-hub.bat`. It uses the neighboring `Desktop` folder only when it contains `index.html` and Git confirms its branch is `main`. Otherwise it asks you to choose the project folder, because the Hub sync source is public GitHub `main`.
4. Open http://127.0.0.1:8765/ in your browser.

## Sync from GitHub

The dashboard previews and syncs the public repository:

- Project: https://github.com/Dnl24x/Desktop
- Branch: `main`

Choose **Preview GitHub sync** to review changes before applying them. Files being replaced are backed up in the Website Test Hub folder. Only files explicitly tracked by a previous hub sync are eligible for removal when they disappear from the repository; local-only files are left untouched.

The Hub reports both the GitHub source branch and the local target branch. Apply is available only when the selected folder is the root of the `Dnl24x/Desktop` Git checkout on `main`; the server enforces the repository and branch even if the folder was chosen manually. A review branch can still be previewed read-only, but cannot be overwritten by a sync from public `main`.

Sync is one-way (GitHub to your PC). It does not upload local edits to GitHub. Commit and push local changes separately before syncing if you need to preserve them.

## Backups, updates, and export

Use **Backup manager** to restore a previous sync backup. **Website Test Hub updates** checks and installs updates from this hub repository:

https://github.com/Dnl24x/Desktop-Test-Hub

Use **Export current project ZIP** to create a ZIP of the local project being previewed.

## Privacy

The server listens only on `127.0.0.1`, so it is accessible from this PC only. Project files are not uploaded automatically.
