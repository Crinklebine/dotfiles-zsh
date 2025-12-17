# zsh Functions Library

A small, version-controlled collection of **generic zsh functions**.

This repository is intended to act as a personal, reusable command‑line toolkit — wrappers, helpers, and small workflows built on top of standard Unix tools.

The functions are:

* Generic and reusable
* Free of personal data
* Safe to share publicly
* Designed to be sourced, not executed directly

---

## Structure

```
zshfn.d/
  *.zsh        # Individual function files
```

Each `.zsh` file contains one or more related function definitions.

---

## Installation

Clone the repository:

```bash
git clone https://github.com/crinklebine/dotfiles-zsh.git ~/dotfiles-zsh
```

Create a symlink so zsh can find the functions:

```bash
ln -s ~/dotfiles-zsh/zshfn.d ~/.zshfn.d
```

Add the following to your `~/.zshrc`:

```zsh
# Load custom zsh functions
if [[ -d "$HOME/.zshfn.d" ]]; then
  for f in "$HOME/.zshfn.d"/*.zsh; do
    [[ -r "$f" ]] && source "$f"
  done
fi
```

Restart your shell or reload:

```bash
source ~/.zshrc
```

---

## Design Principles

* **Functions only** — no aliases, no side effects on load
* **Defensive checks** for required external commands
* **No machine‑specific paths** or personal configuration
* **Fail clearly** with helpful error messages
* **Keep it boring** — boring tools last

Personal paths, secrets, or host‑specific settings should live outside this repository (e.g. in `~/.zshrc.local`).

---

## Requirements

Individual functions may depend on external tools such as:

* `ghostscript`
* `ffmpeg`
* `sox`

Functions are expected to check for required commands and fail gracefully if missing.

---

## License

MIT (or replace with your preferred license).

---

## Notes

This repository is intended to grow slowly over time.
Treat it like a small standard library for your shell — versioned, documented, and easy to move between machines.
