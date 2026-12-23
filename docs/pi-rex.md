# Pi and Rex on a new Mac

Install GNU Stow (`brew install stow`). Run this before `./install.sh link` so Stow links only the individual files, not the whole Rex directory.

```sh
cd ~/gitprojects/dotfiles
stow --no-folding -nv -t "$HOME" pi rex
# If the dry run reports conflicts, compare and back up those files first.
stow --no-folding -t "$HOME" pi rex
```

Keep `--no-folding` even on a fresh Mac. Pi writes credentials, sessions, and caches alongside its configuration. Only `~/.pi/agent/settings.json`, `~/.pi/agent/AGENTS.md`, and `~/.config/rex/init.lua` should link into this repo. If `~/.pi` or `~/.pi/agent` is already a directory symlink, check for local state and migrate it to a real directory before running Stow.

Sign in to Pi on each Mac. Set up `~/.pi/agent/mcp.json` (contains the Obsidian key), the `skills` link to `~/gitprojects/claude-skills/skills`, and Riker at `~/.local/share/riker/packages/riker` separately. The shared instructions assume the jcOS vault is at `/Users/johnchristopher/Obsidian/jcOS`.

Pi writes preferences and changelog versions back to `settings.json`. Review its diff before committing. Use `/reload` in Pi and Ctrl+A then R in Rex to reload configuration.
