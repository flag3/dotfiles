# dotfiles

Managed with [chezmoi](https://www.chezmoi.io/) on macOS, Linux (Ubuntu, including WSL2) and Windows.

## Setup

On a new Mac (Apple silicon), first sign in to iCloud and the App Store, then
install the developer tools, which provide Git:

```sh
xcode-select --install
```

macOS / Linux:

```sh
cd ~ && sh -c "$(curl -fsLS https://get.chezmoi.io)" -- init --apply --source ~/Developments/repos/github.com/flag3/dotfiles flag3
```

Windows (PowerShell, not as administrator, which Scoop refuses; approve the UAC
prompts instead):

```powershell
cd ~; iex "&{$(irm 'https://get.chezmoi.io/ps1')} -- init --apply --source $HOME/Developments/repos/github.com/flag3/dotfiles flag3"
```

The first run asks for the Git name, email address and GitHub username, and
whether the machine is personal; answer no on a work Mac to skip
`Brewfile.personal`, the App Store apps, Lean and `~/.latexmkrc`. Press
Enter to keep the defaults; run `chezmoi init --prompt` to change them. To sign
with another key, set `user.signingkey` in `~/.gitconfig.private`.

Then sign in to 1Password and turn on its SSH agent, which Git needs for GitHub
access and commit signing. On Windows, open a new terminal to pick up `PATH`.

winget installs WSL without a distribution. To add Ubuntu, run this as
administrator, restart if asked, then follow the Linux steps above inside it:

```powershell
wsl --install -d Ubuntu
```

|                 | macOS                | Linux         | Windows       |
| --------------- | -------------------- | ------------- | ------------- |
| Packages        | Homebrew, App Store  | apt           | winget, Scoop |
| CLIs, runtimes  | mise, aqua, npm      | same          | same          |
| fish, tmux      | yes                  | yes           | no            |
| PowerShell      | no                   | no            | yes           |
| GUI apps, font  | yes                  | no            | yes           |

WSL needs no font of its own: the terminal on Windows draws the text. Scoop
installs Hack Nerd Font there, and the Windows Terminal settings select it.

## Usage

```sh
chezmoi edit --apply ~/.config/fish/config.fish  # edit a file
chezmoi re-add                                   # take in changes made by apps
chezmoi diff                                     # preview
chezmoi update                                   # pull and apply
```

`~` holds copies, not links, so edits made directly there must be taken in with
`chezmoi re-add`. It skips templates (`*.tmpl`); change those with `chezmoi edit`.

## Layout

The repository root is the chezmoi source directory: `dot_config/fish` becomes
`~/.config/fish`, and so on (`private_` means mode `0700`).

- `dot_config/`, `bin/`, `private_dot_ssh/`, `dot_*`: files deployed to `~`
- `Brewfile`, `Brewfile.personal`, `apt-packages.txt`, `winget.json`, `scoop.json`, `npm-packages.txt`: package lists
- `run_once_*`, `run_onchange_*`: setup scripts that `chezmoi apply` runs in the order of their numbers
- `.chezmoiignore`: files left out per OS; anything new in the root that does not belong in `~` must be listed here

Scripts run only when they or their list change. To upgrade, use `brew upgrade`,
`mise upgrade`, `apt upgrade`, `winget upgrade` or `scoop update *`.

## References

- [benbrastmckie/.config](https://github.com/benbrastmckie/.config)
- [craftzdog/dotfiles-public](https://github.com/craftzdog/dotfiles-public)
- [kaz/dotfiles](https://github.com/kaz/dotfiles)
