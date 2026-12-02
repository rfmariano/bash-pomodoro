# Pomodoro Bash Timer

A minimal, dependency-light Pomodoro timer implemented as a Bash script. It
alternates between focus sessions and breaks indefinitely, displaying a live
progress bar and sending a desktop notification when each timer ends. Durations
are customizable via command-line arguments.

## Features

- Customizable study and break durations (defaults: 25/5 minutes)
- Classic Pomodoro cycle (loops forever)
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
git clone https://github.com/rfmariano/bash-pomodoro
cd pomodoro
chmod +x pomodoro.sh
```

## Usage

Run with default durations (25 min study, 5 min break):

```bash
./pomodoro.sh
```

Customize study and break times:

```bash
./pomodoro.sh -s 30 -b 10    # 30 min study, 10 min break
./pomodoro.sh --study 50 --break 15
```

View help:

```bash
./pomodoro.sh -h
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

### Command-Line Options

- `-s, --study MINUTES` - Set study/focus time (default: 25)
- `-b, --break MINUTES` - Set break time (default: 5)
- `-h, --help` - Display usage information

## How It Works

- **Argument parsing**: The script uses a `while` loop with a `case` statement
  to parse command-line arguments. It checks for `-s`/`--study` and
  `-b`/`--break` flags, storing values in `STUDY_TIME` and `BREAK_TIME`
  variables (defaults: 25 and 5). The `shift 2` command skips both the flag and
  its value.
- **minutes()**: Converts minutes to seconds by multiplying by 60.
- **format_time()**: Converts seconds back to a readable format (e.g., "5m
  30s").
- **bar()**: Renders a proportional progress bar that updates every second.
  Calculates the percentage completed, fills the bar accordingly, and displays
  elapsed/total time.
- **pomodoro() & relax()**: Wrapper functions that call `bar()` with the
  appropriate duration (passed as arguments) and prompt message.
- **Main loop**: After parsing arguments, an infinite `while true` loop
  alternates between calling `pomodoro $STUDY_TIME` and `relax $BREAK_TIME`,
  waiting for Enter after each phase completes.

## Possible Improvements

- Optional sound alert
- Config file (`~/.config/pomodoro.conf`)
- Session counter + summary on exit
- Colored bar segments (focus vs break) using ANSI colors
- Option to log completed sessions to a file
- Add `-n` / `--no-pause` flag to skip the Enter prompt between sessions

## License

This project is released under the [MIT LICENSE](LICENSE).

## Contributing

Feel free to open issues or PRs with enhancements (flags, configuration, sound,
etc.).
