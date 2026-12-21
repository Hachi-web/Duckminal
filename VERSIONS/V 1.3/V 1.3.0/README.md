# Duckminal v1.3.0

Duckminal is a small Bash command-line toolbox. Its commands cover simple file operations, a usage counter, a password-protected counter reset, a small game, DuckDuckGo search, and development self-tests.

> **AI assistance:** some parts of this project were developed with AI assistance, notably `duck search` and `duck test`, as well as documentation and installation material. AI-generated code can contain mistakes; review and test it before relying on it. Please report bugs through the project issue tracker.

## What's new in 1.3.0

- `duck search <terms>` opens a DuckDuckGo web search in the default browser. It does not retrieve results into the terminal.
- `duck test` runs development self-tests in a temporary directory instead of the former CPU benchmark.
- The installer adds shell integration for Bash, Zsh, and Fish so `duck goTo` and `duck home` can change the current terminal directory.

## Installation

### From a clone

```bash
git clone https://github.com/Hachi-web/Duckminal.git
cd Duckminal
./VERSIONS/V\ 1.3/V\ 1.3.0/install.sh
```

The versioned installer uses the `duck` file beside it. It installs the command into `~/.local/bin`, creates `~/.config/duckminal/.env` if needed, and adds shell integration to the detected shell configuration file.

### One-liner for 1.3.0

```bash
curl -fsSL 'https://raw.githubusercontent.com/Hachi-web/Duckminal/main/VERSIONS/V%201.3/V%201.3.0/install.sh' | bash
```

This versioned installer downloads the matching `duck` script if it is not beside the installer.

### Installer options

| Option | Effect |
| --- | --- |
| `--dir DIR` | Install in `DIR` instead of `~/.local/bin` (or set `DUCK_INSTALL_DIR`) |
| `--no-modify-path` | Do not edit the shell configuration; `goTo` and `home` will not change the calling shell's directory |
| `--uninstall` | Remove the installed command and installer-managed shell block |
| `--purge` | With `--uninstall`, also delete `~/.config/duckminal` |
| `-h`, `--help` | Show installer help |

Environment variables:

- `DUCK_INSTALL_DIR`: alternate install directory
- `DUCK_URL`: alternate source for `duck` when no adjacent `duck` file is available

The installer does not require administrator privileges. Re-running it replaces the installed command and preserves an existing configuration.

## Commands

Run commands as:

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
| `duck deleteFile <file>` | Delete a file after confirmation |
| `duck deleteFolder <folder>` | Delete a folder and its contents after confirmation |
| `duck getFs` | List non-directory entries in the current folder |
| `duck getDateFs <file>` | Display a file's last modification date |
| `duck date` | Display the current date |
| `duck goTo <folder>` | Change the current terminal directory (requires shell integration) |
| `duck home` | Change to the home directory (requires shell integration) |

### Counter and password

The configuration is stored in `~/.config/duckminal/.env`. It contains `DUCKDUCKUSE` and `DUCKPASSWORD`. The password is stored as plain text; it is a toy lock, not a security feature.

| Command | Description |
| --- | --- |
| `duck duckDuckUse` | Show the usage counter |
| `duck clear` | Reset the counter to zero after password verification |
| `duck changePassword` | Change the password after verifying the old one |

### Maintenance and development

| Command | Description |
| --- | --- |
| `duck help` | Show the built-in command list |
| `duck version` | Show the version |
| `duck update` | Download and replace the running script after Bash syntax checks |
| `duck test` | Run development self-tests using a temporary home and working directory |
| `duck search <terms>` | Open a DuckDuckGo search in the default browser |

`duck test` checks Bash syntax, file and folder operations with spaces, expected exit codes, password rejection, and counter reset. Its test files are temporary and removed afterwards. The normal invocation still updates the user's usage counter once.

`duck search` needs Python 3 to encode the search terms and a browser opener: `xdg-open` on Linux or `open` on macOS. Search results are displayed in the browser, not in the terminal.

### For fun

| Command | Description |
| --- | --- |
| `duck duckDuckGame` | Play Duck, Qwack, or Goose against the computer |
| `duck duck` | Print the Duckminal duck message |
| `duck venerate` | Pay respect to the great ducks |
| `duck contributions` | Show the contribution message |
| `duck devlop` | Show development contact information |

## Known issues in this release

- **`duck getDateFs` may fail on GNU/Linux.** The current script invokes `date -r -- <file> <format>`, but GNU `date` does not accept that argument arrangement. A portable implementation should use platform-specific syntax or a tool with consistent file-mtime support, and should be tested on both GNU/Linux and macOS.
- **The built-in help text is stale for `duck test`.** It still describes a CPU benchmark requiring `bc`, while the command actually runs self-tests and does not use `bc`.
- **`duck update` does not target this archived release.** Its default URL points to the repository's root `duck` on `main`, not to `VERSIONS/V 1.3/V 1.3.0/duck`; it may therefore replace 1.3.0 with a different version.
- **`duck update` checks syntax, not authenticity.** A downloaded file can pass the Bash syntax check without being an official release; this check is not a cryptographic integrity guarantee.
- **Shell integration should still be tested in each supported shell.** The installer now adds the `duck` function even when the install directory is already in `PATH`, but shell startup files and shell-specific behavior can vary.

## Requirements

- Bash
- Standard command-line utilities used by the selected commands
- Python 3 and a supported browser opener for `duck search`
- macOS or Linux

## Uninstall

With the repository available:

```bash
./VERSIONS/V\ 1.3/V\ 1.3.0/install.sh --uninstall
./VERSIONS/V\ 1.3/V\ 1.3.0/install.sh --uninstall --purge
```

The first command keeps the counter and password configuration; the second removes it too.

## Project

Project page: [github.com/Hachi-web/Duckminal](https://github.com/Hachi-web/Duckminal)

Questions and bug reports: [canardteamdev@gmail.com](mailto:canardteamdev@gmail.com)
