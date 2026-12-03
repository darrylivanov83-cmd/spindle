# Spindle

A drag-and-drop MP3 player for Linux. Drop files in, press play. It runs locally in your browser, reads song titles and cover art from your files, and sends nothing anywhere.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/darrylivanov83-cmd/spindle/main/install.sh | bash
```

Or clone it:

```bash
git clone https://github.com/darrylivanov83-cmd/spindle.git
cd spindle && ./install.sh
```

It installs to `~/.local` (no sudo) and needs only `python3`. Spindle also shows up in your app menu.

## Use

```bash
spindle
```

Drag MP3s into the window. They are saved to `~/Music/Spindle`, so they are there next time you open it. The download button on each song (and in the side bar) copies songs to your Downloads folder. Space plays/pauses, left/right arrows skip 5 seconds, and your keyboard media keys work. Spindle quits when you close its tab.

Options: `--no-open`, `--keep-alive`, `--port N`.

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/darrylivanov83-cmd/spindle/main/install.sh | bash -s -- --uninstall
```
