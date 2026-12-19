# Dotfiles

Shared macOS and Linux dotfiles in one repository.

## Install

### macOS

```sh
git clone https://github.com/wiggly-sheets/dotfiles.git ~/dotfiles
cd ~/dotfiles
./setup.sh
```

### Linux (Debian/Mint)

```sh
git clone https://github.com/wiggly-sheets/dotfiles.git ~/dotfiles
cd ~/dotfiles
./setup.sh
```

The script detects the OS, installs or checks for GNU Stow, links shared configs from `common/`, then links OS-specific configs from `macos/` or `linux/`.

## Stow

```sh
cd ~/dotfiles
stow -d common -t ~/.config .
stow -d macos -t ~/.config .   # macOS only
stow -d linux -t ~/.config .    # Linux only
```

## Yazi plugins

```sh
ya pkg install
```
