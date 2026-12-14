# hammerspoon-window-hotkeys

A small [Hammerspoon](https://www.hammerspoon.org) config for macOS that:

- **Ctrl+Option+→ / ←** moves the focused window to the next/previous display and makes it fill the screen.
- **Ctrl+Option+Enter** makes the focused window fill its current screen (no native full-screen Space, so Cmd+Tab keeps working).
- Automatically leaves native full-screen for regular apps and fills the screen instead. Steam, Steam Link, Parsec and games run from `steamapps` / `Games` folders are left alone.

## Install

```bash
brew install --cask hammerspoon   # or --appdir="$HOME/Applications" if you have no admin rights
cp init.lua ~/.hammerspoon/init.lua
```

Open Hammerspoon, grant it Accessibility permission (System Settings → Privacy & Security → Accessibility), then choose *Reload Config*.

Edit `keepFullscreen` / `keepNames` in `init.lua` to add apps that should stay in full screen.
