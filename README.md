# 🦆 Duckminal v1.2.1

Copilote is used for repare bug and only for this.

The README.md and install.sh files were written by an AI because the developer doesn't know how to write them.

A tiny terminal toolbox where every command ends with a **duck**.

Create files and folders, move things around, play a game of Duck Duck Goose, and keep a usage counter protected by a password, all from one command: `duck`.

> Not made by a duck. Sorry.

Project page: [github.com/Hachi-web/Duckminal](https://github.com/Hachi-web/Duckminal)

## What's new in 1.2.1

Changes since 1.2.0:

- Shell argument handling is safer for names containing spaces.
- Invalid counters and missing commands now produce clear errors and exit codes.
- `clear` reliably resets the counter to 0.
- Bash/Zsh/Fish integration now supports `goTo` and `home`.
- Configuration writes are checked and saved atomically.
- `duck test` runs development self-tests in a temporary directory: Bash syntax, file/folder operations with spaces, and expected error/password exit codes. It cleans up after itself and does not need `bc`.

## Previous release: 1.2.0

Changes since 1.1.3:

- **`duck help`** lists every command.
- **`duck update`** downloads the latest `duck` from the repository and replaces the installed one. The downloaded file is checked first; if anything fails, nothing is changed, and your counter and password are kept.
- **`duck version`** prints the version.
- **The usage counter works again**: it is read at every call, and the config file is rewritten instead of growing at each call.
- **`duck changePassword`** really saves the new password, and special characters in it are now safe.
- **`duck clear`** really resets the counter to 0.
- **Exit codes**: a command that fails now makes `duck` exit with an error code.
- If the config file doesn't exist when `duck` runs, it asks you to choose the duckPassword (press Enter to keep `password`).

Older versions are kept in the [`VERSIONS`](VERSIONS) folder.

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

`~/.config/duckminal/.env` holds two values: `DUCKDUCKUSE` (the usage counter) and `DUCKPASSWORD` (the duckPassword, `password` by default; if the file doesn't exist when `duck` first runs, it asks you to choose one).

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
| `duck help` | List every command |
| `duck version` | Show the version of Duckminal |
| `duck update` | Download the latest `duck` from the repository (`DUCK_URL` to change the source) and replace the installed one. The file is checked first (bash script, valid syntax); if anything fails, nothing is changed. Your counter and your duckPassword are kept. |
| `duck test` | Run development self-tests for syntax, file operations, argument handling and error codes. Tests use a temporary directory, clean it up, and do not need `bc`. |

### For fun

| Command | Description |
| --- | --- |
| `duck duckDuckGame` | Play Duck, Qwack or Goose against the computer |
| `duck duck` | Why do you write two times duck? |
| `duck venerate` | Pay respect to the great ducks (ends with the contact address) |
| `duck contributions` | Who made this (and who didn't) |
| `duck devlop` | Who develops Duckminal and how to reach the team |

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
- macOS or Linux

## Contributing

Found a bug? Report it in the [GitHub issues](https://github.com/Hachi-web/Duckminal/issues), please.

- Grégoire Leguay
- Not made by Chuck Norris, but he would have done it better
- Not made by DuckDuckGo, but it is a good search engine

## Contact

The project lives at [github.com/Hachi-web/Duckminal](https://github.com/Hachi-web/Duckminal).
Questions, ideas, duck sightings: contact us at [canardteamdev@gmail.com](mailto:canardteamdev@gmail.com).
