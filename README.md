# Pomodoro Bash Timer

A minimal, dependency-light Pomodoro timer implemented as a Bash script. It
alternates between a 25‑minute focus session and a 5‑minute break indefinitely,
displaying a live progress bar and sending a desktop notification when each
timer ends.

## Features

- 25/5 classic Pomodoro cycle (loops forever)
- Textual progress bar with elapsed vs total time
- Desktop notifications via `notify-send`
- Pause gate between sessions (press Enter to continue)
- Simple, single-file script

## Requirements

- Bash
- `notify-send` (from `libnotify`)
  - Debian/Ubuntu: `sudo apt install libnotify-bin`
  - Fedora: `sudo dnf install libnotify`
  - Arch: `sudo pacman -S libnotify`
- A terminal that supports ANSI escape sequences

The script will still run without `notify-send`, but notifications will be
skipped.

## Installation

Clone or copy the single script:

```bash
git clone https://github.com/Biri0/bash-pomodoro
cd pomodoro
chmod +x pomodoro.sh
```

## Usage

Run directly:

```bash
./pomodoro.sh
```

Press `Ctrl+C` at any time to exit the loop.

### Recommended Alias (Full Path)

Using a full absolute path in your alias avoids breakage if your working
directory changes.

Determine the full path:

```bash
readlink -f pomodoro.sh   # or: realpath pomodoro.sh
```

Add to your shell profile (`~/.bashrc`, `~/.zshrc`, etc.):

```bash
alias pomo='/full/path/to/pomodoro.sh'
```

Reload your shell or `source ~/.bashrc`, then run:

```bash
pomo
```

### Customizing Durations (Manual Edit for Now)

Currently durations are fixed (25 min focus, 5 min break). To change them,
adjust the calls inside `pomodoro.sh`:

```bash
bar $(minutes 25) "Get ready to relax! Press Enter to start..."
bar $(minutes 5)  "Get ready to focus! Press Enter to start..."
```

You could, for example, make them `50` and `10` for a 50/10 cycle.

## How It Works

- `minutes()` converts minutes to seconds.
- `bar()` renders a proportional progress bar updating each second.
- After each phase finishes it sends a notification and waits for Enter before
  starting the next phase.
- Infinite loop alternates focus and break.

## Possible Improvements

- Add CLI flags: `-w 25 -b 5 -n` (work, break, no-pause)
- Optional sound alert
- Config file (`~/.config/pomodoro.conf`)
- Session counter + summary on exit
- Colored bar segments (focus vs break) using ANSI colors
- Option to log completed sessions to a file

## License

This project is released under the [MIT LICENSE](LICENSE).

## Contributing

Feel free to open issues or PRs with enhancements (flags, configuration, sound,
etc.).
