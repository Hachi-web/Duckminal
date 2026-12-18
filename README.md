# 🦆 Duckminal v1.1.3

The README.md and install.sh files were written by an AI because the developer doesn't know how to write them.

A tiny terminal toolbox where every command ends with a **duck**.

Create files and folders, move things around, play a game of Duck Duck Goose, and keep a usage counter protected by a password, all from one command: `duck`.

> Not made by a duck. Sorry.

Project page: [github.com/Hachi-web/Duckminal](https://github.com/Hachi-web/Duckminal)

## What's new in 1.1.3

Changes since 1.1.2:

- **`duck devlop`** shows who develops Duckminal and how to reach the team.
- **`duck venerate`** now ends with the contact address.
- **`duck test`** runs 1,000,000 computations and no longer depends on `perl` for its timer: it uses the nanoseconds of `date` when available, then `perl`, then whole seconds. `bc` is still needed.

## Install

No admin password, no `sudo`. Everything is installed in your home directory.

### From a clone

```bash
git clone https://github.com/Hachi-web/Duckminal.git
cd Duckminal
./install.sh
```

### One-liner

```bash
curl -fsSL https://raw.githubusercontent.com/Hachi-web/Duckminal/main/install.sh | bash
```

In that case, the installer downloads the `duck` file from the repository (`main` branch). You can point it elsewhere with `DUCK_URL`.

Then open a new terminal and try:

```bash
duck date
```

### What the installer does

- puts the `duck` command in `~/.local/bin`
- creates `~/.config/duckminal/.env` (your usage counter and your password) if it doesn't exist
- adds a small block to your shell config file (zsh, bash or fish) that puts `~/.local/bin` in your `PATH` (only if it isn't already there) and defines a `duck` function, so that `duck goTo` and `duck home` can really change the folder of your terminal

`install.sh` copies the `duck` file that sits next to it (it must stay in the same folder). Once installed, **you can delete the repository and every other file**: `duck` lives in `~/.local/bin` and keeps working on its own.

### Installer options

| Option | Effect |
| --- | --- |
| `--dir DIR` | Install in `DIR` instead of `~/.local/bin` (or set `DUCK_INSTALL_DIR`) |
| `--no-modify-path` | Don't touch your shell config file (`goTo` and `home` will then be unable to change your folder) |
| `--uninstall` | Remove the `duck` command |
| `--purge` | With `--uninstall`, also delete `~/.config/duckminal` |
| `-h`, `--help` | Show help |

Environment variables: `DUCK_INSTALL_DIR` (same as `--dir`) and `DUCK_URL` (where to download `duck` when there is no local copy).

Running the installer again is safe: it updates `duck` and keeps your config.

## Repository content

| File | Role |
| --- | --- |
| `duck` | The command itself (a bash script) |
| `install.sh` | Installer: copies `duck` to `~/.local/bin` and sets everything up |
| `README.md` | This file |

## Usage

```bash
duck <command> [arguments]
```

Every command ends with a **duck**.

### Files and folders

| Command | Description |
| --- | --- |
| `duck newFolder <name>` | Create a folder |
| `duck newFile <name>` | Create an empty file |
| `duck moveFs <source> <destination>` | Move a file or folder |
| `duck renameFs <old> <new>` | Rename a file or folder |
| `duck deleteFile <file>` | Delete a file (asks for confirmation) |
| `duck deleteFolder <folder>` | Delete a folder and its content (asks for confirmation) |
| `duck getFs` | List the files of the current directory (folders are hidden) |
| `duck getDateFs <file>` | Show the last modification date of a file |
| `duck date` | Show the current date |
| `duck goTo <folder>` | Go to a folder |
| `duck home` | Go to your home folder |

> **Note:** a script cannot change the folder of the terminal that launched it. That's why the installer adds a small `duck` function to your shell config file: it runs the script, then does the `cd` for you. Open a new terminal after installing so it gets loaded. Without it, `goTo` and `home` only print a hint.

### Counter and password

`~/.config/duckminal/.env` holds two values: `DUCKDUCKUSE` (the usage counter) and `DUCKPASSWORD` (the duckPassword, `password` by default).

| Command | Description |
| --- | --- |
| `duck duckDuckUse` | Show the usage counter |
| `duck clear` | Reset the counter (asks for the duckPassword) |
| `duck changePassword` | Change the duckPassword (asks for the old one first) |

If you type a command that doesn't exist, `duck` tells you so, shows your counter and prints the version (`VERSION=...`).

> The duckPassword is stored in clear text in the config file: it's a toy lock, not security. Change the default one with `duck changePassword`.

### Maintenance

| Command | Description |
| --- | --- |
| `duck test` | A small CPU benchmark: runs 1,000,000 random-number computations and prints how long it took. Needs `bc` (the timer uses `date`, or `perl` when `date` has no nanoseconds). |

### For fun

| Command | Description |
| --- | --- |
| `duck duckDuckGame` | Play Duck, Qwack or Goose against the computer |
| `duck duck` | Why do you write two times duck? |
| `duck venerate` | Pay respect to the great ducks (ends with the contact address) |
| `duck contributions` | Who made this (and who didn't) |
| `duck devlop` | Who develops Duckminal and how to reach the team |

## Known issues

- **This version does not run.** Syntax error at line 212: the `devlop` command is missing its closing `;;`. Adding `;;` after its last `echo` fixes it.
- **The config is reset at every command (even once that is fixed).** The "create the config if it doesn't exist" test is commented out, so each run appends `DUCKDUCKUSE=0` and an empty `DUCKPASSWORD=`. Result: the counter goes back to 0, `password` is rejected, an empty password is accepted, and `duck changePassword` is forgotten by the next command.
- **No password prompt on first run.** The function meant to ask for one (`duckPasswordIfNotExist`) is never called.
- **Wrong version number.** The script says `VERSION=1.2.0`, and prints it for unknown commands.
- The issues of 1.1.2 (counter that doesn't count, `goTo` with relative paths, growing config file, apostrophe in a password) still apply.

## Uninstall

```bash
./install.sh --uninstall           # remove the command
./install.sh --uninstall --purge   # also remove your config (counter and password)
```

Or by hand:

```bash
rm ~/.local/bin/duck
rm -r ~/.config/duckminal
```

If you installed with the one-liner and no longer have the repository, run:

```bash
curl -fsSL https://raw.githubusercontent.com/Hachi-web/Duckminal/main/install.sh | bash -s -- --uninstall
```

## Requirements

- `bash`
- standard Unix tools (`mkdir`, `touch`, `mv`, `rm`, `ls`, `date`, `grep`)
- `bc` only for `duck test` (`perl` is optional)
- macOS or Linux

## Contributing

Found a bug? Report it in the [GitHub issues](https://github.com/Hachi-web/Duckminal/issues), please.

- Grégoire Leguay
- Not made by Chuck Norris, but he would have done it better
- Not made by DuckDuckGo, but it is a good search engine

## Contact

The project lives at [github.com/Hachi-web/Duckminal](https://github.com/Hachi-web/Duckminal).
Questions, ideas, duck sightings: contact us at [canardteamdev@gmail.com](mailto:canardteamdev@gmail.com).
