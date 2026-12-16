# 🦆 Duckminal
The README.md and install.sh files were written by an AI because the developer doesn't know how to write them.

A tiny terminal toolbox where every command ends with a **duck**.

Create files and folders, move things around, play a game of Duck Duck Goose, and keep track of how many times you've used the tool, all from one command: `duck`.

> Not made by a duck. Sorry.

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

## Repository content

| File | Role |
| --- | --- |
| `duck` | The command itself (a bash script) |
| `install.sh` | Installer: copies `duck` to `~/.local/bin` and sets everything up |
| `README.md` | This file |

Then open a new terminal and try:

```bash
duck date
```

### What the installer does

- puts the `duck` command in `~/.local/bin`
- creates `~/.config/duckminal/.env` (your usage counter) if it doesn't exist
- adds `~/.local/bin` to your `PATH` in your shell config file (zsh, bash or fish), only if it isn't already there

`install.sh` copies the `duck` file that sits next to it (it must stay in the same folder). Once installed, **you can delete the repository and every other file**: `duck` lives in `~/.local/bin` and keeps working on its own.

### Installer options

| Option | Effect |
| --- | --- |
| `--dir DIR` | Install in `DIR` instead of `~/.local/bin` (or set `DUCK_INSTALL_DIR`) |
| `--no-modify-path` | Don't touch your shell config file |
| `--uninstall` | Remove the `duck` command |
| `--purge` | With `--uninstall`, also delete `~/.config/duckminal` |
| `-h`, `--help` | Show help |

Environment variables: `DUCK_INSTALL_DIR` (same as `--dir`) and `DUCK_URL` (where to download `duck` when there is no local copy).

Running the installer again is safe: it updates `duck` and keeps your counter.

## Usage

```bash
duck <command> [arguments]
```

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
| `duck goTo <folder>` | Go to a folder (see the note below) |
| `duck home` | Go to your home folder (see the note below) |

> **Note:** `duck` runs in its own process, so `goTo` and `home` cannot change the working directory of your terminal. This is how every standalone script behaves.

### For fun

| Command | Description |
| --- | --- |
| `duck duckDuckGame` | Play Duck, Qwack or Goose against the computer |
| `duck duck` | Why do you write two times duck? |
| `duck venerate` | Pay respect to the great ducks |
| `duck contributions` | Who made this (and who didn't) |

### The duckDuckUse counter

Every call to `duck` increases a counter stored in `~/.config/duckminal/.env`.
If you type a command that doesn't exist, `duck` tells you how many times you've used it so far.

`duck clear` resets the counter, but you will need the **duckPassword**. Good luck.

## Uninstall

```bash
./install.sh --uninstall           # remove the command
./install.sh --uninstall --purge   # also remove your counter
```

Or by hand:

```bash
rm ~/.local/bin/duck
rm -r ~/.config/duckminal
```

If you installed with the one-liner and no longer have the repository, run:

```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_USER/YOUR_REPO/main/install.sh | bash -s -- --uninstall
```

## Requirements

- `bash`
- standard Unix tools (`mkdir`, `touch`, `mv`, `rm`, `ls`, `date`, `grep`)
- macOS or Linux

## Contributing

Found a bug? Report it in the GitHub issues, please.

- Grégoire Leguay
- Not made by Chuck Norris, but he would have done it better
- Not made by DuckDuckGo, but it is a good search engine
