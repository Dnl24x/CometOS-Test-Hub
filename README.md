# CometOS Test Hub

A tiny local preview server for the CometOS project. It uses only Python's standard library.

## Start it

1. Download this repository using the green **Code → Download ZIP** button.
2. Extract the ZIP.
3. Open `start-hub.bat` in Notepad and replace the example project path with your actual CometOS folder path.
4. Double-click `start-hub.bat`.
5. Open `http://127.0.0.1:8765/` in Opera GX.

The hub previews the real project folder. Save changes in VS Code and refresh the preview.
Use **Export current project ZIP** to create a ZIP of the exact version you are testing, then upload that ZIP into ChatGPT so I can inspect and edit that same snapshot.

## Important limitation

This server listens only on `127.0.0.1`, so it is private to your PC. ChatGPT cannot directly connect to your localhost or watch files on your computer. The export/upload step is how you share the exact current project with me. No files are uploaded anywhere automatically.
