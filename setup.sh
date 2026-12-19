#!/bin/bash
# ==========================================================================
# Dotfiles Setup Script
# Run after cloning to link configs and install packages.
# Supports macOS (Homebrew) and basic Linux detection.
# ==========================================================================

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# User-tunable settings (override via env or edit here)
INTERACTIVE="${INTERACTIVE:-true}"   # true: prompt on failures; false: non-interactive
RETRY_ATTEMPTS="${RETRY_ATTEMPTS:-2}" # retries for failed steps

RED="\033[0;31m"
GREEN="\033[0;32m"
YELLOW="\033[1;33m"
BLUE="\033[0;34m"
NC="\033[0m"

print_status() { echo -e "${BLUE}==>${NC} $1"; }
print_success() { echo -e "${GREEN}✓${NC} $1"; }
print_warning() { echo -e "${YELLOW}⚠${NC} $1"; }
print_error() { echo -e "${RED}✗${NC} $1"; }

run_step() {
  local desc="$1"; shift
  local attempt=0
  while true; do
    if "$@"; then
      return 0
    fi
    attempt=$((attempt + 1))
    if [[ "$INTERACTIVE" == "true" ]]; then
      local reply
      read -r -p "Step '$desc' failed. Retry? (y/N): " reply || true
      [[ "$reply" =~ ^[Yy]$ ]] || break
    else
      if (( attempt > RETRY_ATTEMPTS )); then
        break
      fi
      sleep 1
    fi
  done
  print_warning "Step '$desc' failed; continuing"
  return 1
}

# ==========================================================================
# OS DETECTION
# ==========================================================================
detect_os() {
  case "$(uname -s)" in
    Darwin*)
      OS="macos"
      print_status "Detected OS: macOS"
      ;;
    Linux*)
      if [[ -f /etc/arch-release ]]; then
        OS="arch"
      elif [[ -f /etc/debian_version ]]; then
        OS="debian"
      else
        OS="linux"
      fi
      print_status "Detected OS: Linux ($OS)"
      ;;
    *)
      OS="unknown"
      print_warning "Unknown OS: $(uname -s)"
      ;;
  esac
}

# ==========================================================================
# HOMEBREW
# ==========================================================================
brew_prefix() {
  if command -v brew >/dev/null 2>&1; then
    brew --prefix
  elif [[ -x /opt/homebrew/bin/brew ]]; then
    echo /opt/homebrew
  elif [[ -x /usr/local/bin/brew ]]; then
    echo /usr/local
  else
    return 1
  fi
}

setup_homebrew() {
  if [[ "$OS" != "macos" ]]; then
    print_status "Skipping Homebrew setup (not on macOS)"
    return 0
  fi

  print_status "Setting up Homebrew..."
  if ! command -v brew >/dev/null 2>&1; then
    print_status "Installing Homebrew..."
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi

  print_success "Homebrew ready: $(brew --prefix)"
}

# ==========================================================================
# SYMLINKS
# ==========================================================================
setup_symlinks() {
  print_status "Stowing config directories..."
  mkdir -p "$HOME/.config"

  # Clean up broken symlinks and stale backups in ~/.config.
  find "$HOME/.config" -maxdepth 1 -type l ! -exec test -e {} \; -delete 2>/dev/null || true
  find "$HOME/.config" -maxdepth 1 -name '*.bak' -type d -exec rm -rf {} + 2>/dev/null || true

  local stow_dirs=("$DOTFILES_DIR/common")
  if [[ "$OS" == "macos" ]]; then
    stow_dirs+=("$DOTFILES_DIR/macos")
  fi

  local dir subdir name target
  for dir in "${stow_dirs[@]}"; do
    for subdir in "$dir"/*/; do
      [[ -d "$subdir" ]] || continue
      name="$(basename "$subdir")"
      target="$HOME/.config/$name"
      if [[ -L "$target" ]]; then
        rm "$target"
      elif [[ -e "$target" ]]; then
        print_warning "Backing up existing $target to $target.bak"
        mv "$target" "$target.bak"
      fi
    done
  done

  if command -v stow >/dev/null 2>&1; then
    for dir in "${stow_dirs[@]}"; do
      if ! stow -d "$dir" -t "$HOME/.config" --restow .; then
        print_warning "stow failed for $dir; falling back to direct symlinks"
        for subdir in "$dir"/*/; do
          [[ -d "$subdir" ]] || continue
          name="$(basename "$subdir")"
          target="$HOME/.config/$name"
          [[ -e "$target" ]] || ln -s "$subdir" "$target"
        done
      fi
    done
  else
    print_warning "GNU Stow not found; using direct symlinks"
    for dir in "${stow_dirs[@]}"; do
      for subdir in "$dir"/*/; do
        [[ -d "$subdir" ]] || continue
        name="$(basename "$subdir")"
        target="$HOME/.config/$name"
        [[ -e "$target" ]] || ln -s "$subdir" "$target"
      done
    done
  fi

  local zsh_dir="$DOTFILES_DIR/common/zsh"
  if [[ -f "$zsh_dir/.zshrc" ]]; then
    ln -sfn "$zsh_dir/.zshrc" "$HOME/.zshrc"
  fi
  if [[ -f "$zsh_dir/.zshenv" ]]; then
    ln -sfn "$zsh_dir/.zshenv" "$HOME/.zshenv"
  fi
  if [[ -f "$DOTFILES_DIR/common/powerlevel10k/.p10k.zsh" ]]; then
    ln -sfn "$DOTFILES_DIR/common/powerlevel10k/.p10k.zsh" "$HOME/.p10k.zsh"
  fi

  # Ensure Powerlevel10k theme is available on Linux (clone if missing).
  if [[ ! -r "$HOME/.local/share/powerlevel10k/powerlevel10k.zsh-theme" && "$OS" != "macos" ]]; then
    mkdir -p "$HOME/.local/share"
    if command -v git >/dev/null 2>&1; then
      run_step "clone powerlevel10k" git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$HOME/.local/share/powerlevel10k" || true
    fi
  fi
  if [[ -f "$DOTFILES_DIR/common/git/.gitconfig" ]]; then
    ln -sfn "$DOTFILES_DIR/common/git/.gitconfig" "$HOME/.gitconfig"
  fi
  if [[ -f "$DOTFILES_DIR/common/tmux/.tmux.conf" ]]; then
    ln -sfn "$DOTFILES_DIR/common/tmux/.tmux.conf" "$HOME/.tmux.conf"
  fi

  print_success "Symlinks created"
}

# ==========================================================================
# SKILLS
# ==========================================================================
setup_skills() {
  print_status "Linking skills into agent harnesses..."
  mkdir -p "$HOME/.agents"
  if [[ -e "$HOME/.agents/skills" && ! -L "$HOME/.agents/skills" ]]; then
    print_warning "~/.agents/skills is a real directory; leaving it alone"
  else
    ln -sfn "$DOTFILES_DIR/skills" "$HOME/.agents/skills"
  fi

  # Only OpenCode is used; skills are referenced directly via opencode.json.
  # (Other harness skill dirs are not linked.)

  local lock_dir
  if [[ -n "${XDG_STATE_HOME:-}" ]]; then
    lock_dir="$XDG_STATE_HOME/skills"
  else
    lock_dir="$HOME/.agents"
  fi
  mkdir -p "$lock_dir"
  if [[ -f "$lock_dir/.skill-lock.json" && ! -L "$lock_dir/.skill-lock.json" ]]; then
    mv "$lock_dir/.skill-lock.json" "$lock_dir/.skill-lock.json.bak"
    print_warning "Backed up existing skill lock to $lock_dir/.skill-lock.json.bak"
  fi
  ln -sfn "$DOTFILES_DIR/skills/.skill-lock.json" "$lock_dir/.skill-lock.json"

  print_success "Skills linked"
}

# ==========================================================================
# PACKAGES
# ==========================================================================
install_packages() {
  if [[ "$OS" == "macos" ]]; then
    print_status "Installing packages via Homebrew..."
    local brew_bin=""
    for candidate in "$(command -v brew 2>/dev/null)" /opt/homebrew/bin/brew /usr/local/bin/brew; do
      [[ -x "$candidate" ]] && { brew_bin="$candidate"; break; }
    done
    if [[ -z "$brew_bin" ]]; then
      print_warning "Homebrew not found; skipping brew bundle"
      return 0
    fi
    eval "$("$brew_bin" shellenv)" 2>/dev/null || true
    run_step "brew update" "$brew_bin" update || true
    local brewfile=""
    for candidate in "$DOTFILES_DIR/Brewfile" "$DOTFILES_DIR/macos/homebrew/Brewfile"; do
      [[ -f "$candidate" ]] && { brewfile="$candidate"; break; }
    done
    if [[ -z "$brewfile" ]]; then
      brewfile="$(find "$DOTFILES_DIR" -type f -name 'Brewfile' -print -quit 2>/dev/null || true)"
    fi
    if [[ -n "$brewfile" && -f "$brewfile" ]]; then
      print_status "Using Brewfile: $brewfile"
      run_step "brew bundle" "$brew_bin" bundle install --file="$brewfile" || true
    else
      print_warning "No Brewfile found; skipping brew bundle"
    fi
    print_success "Package step complete"
  elif [[ "$OS" == "arch" ]]; then
    print_warning "Install packages manually with pacman/yay on Arch"
  elif [[ "$OS" == "debian" || "$OS" == "linux" ]]; then
    print_status "Installing packages via apt..."
    local apt_bin=""
    for candidate in "$(command -v apt-get 2>/dev/null)" "$(command -v apt 2>/dev/null)" /usr/bin/apt-get /usr/bin/apt /usr/local/bin/apt-get /usr/local/bin/apt; do
      [[ -n "$candidate" && -x "$candidate" ]] && { apt_bin="$candidate"; break; }
    done
    if [[ -z "$apt_bin" ]]; then
      print_warning "apt/apt-get not found; skipping apt packages"
      return 0
    fi
    run_step "apt update" sudo "$apt_bin" update || true
    local pkgfile=""
    for candidate in "$DOTFILES_DIR/common/apt/packages.txt" "$DOTFILES_DIR/apt-packages.txt"; do
      [[ -f "$candidate" ]] && { pkgfile="$candidate"; break; }
    done
    if [[ -n "$pkgfile" ]]; then
      print_status "Using package list: $pkgfile"
      run_step "apt install" bash -c "while IFS= read -r pkg; do [[ -z \"\$pkg\" || \"\$pkg\" =~ ^# ]] && continue; sudo '$apt_bin' install -y \"\$pkg\" || true; done < '$pkgfile'" || true
    else
      print_warning "No apt package list found; skipping apt install"
    fi
    print_success "Package step complete"
  else
    print_warning "Unknown package manager for this OS"
  fi
}

# ==========================================================================
# TOUCH ID
# ==========================================================================
setup_touchid() {
  if [[ "$OS" != "macos" ]]; then
    return 0
  fi
  print_status "Setting up Touch ID for sudo..."
  if [[ -f /etc/pam.d/sudo ]] && grep -q "pam_tid.so" /etc/pam.d/sudo; then
    print_success "Touch ID already enabled"
    return 0
  fi
  if [[ -f /etc/pam.d/sudo ]] && sudo -n true 2>/dev/null; then
    sudo cp /etc/pam.d/sudo /etc/pam.d/sudo.bak 2>/dev/null || true
    sudo sed -i "" "2i\\
auth       sufficient     pam_tid.so" /etc/pam.d/sudo 2>/dev/null && print_success "Touch ID enabled" || print_warning "Touch ID enable failed"
  else
    print_warning "Touch ID not enabled (sudo not cached); run manually later"
  fi
}

setup_halloy_themes() {
  print_status "Linking Halloy themes into config (outside git)..."
  local themes_target rel_target link
  if [[ "$OS" == "macos" ]]; then
    themes_target="$HOME/Library/Application Support/halloy/themes"
    rel_target="../../../Library/Application Support/halloy/themes"
  else
    themes_target="$HOME/.local/share/halloy/themes"
    rel_target="../../../.local/share/halloy/themes"
  fi
  mkdir -p "$themes_target"
  link="$HOME/.config/halloy/themes"
  if [[ -e "$link" && ! -L "$link" ]]; then
    print_warning "Halloy themes path exists; leaving it alone"
  else
    ln -sfn "$rel_target" "$link"
  fi
  print_success "Halloy themes linked"
}

# ==========================================================================
# MAIN
# ==========================================================================
main() {
  echo ""
  echo "Dotfiles Setup"
  echo ""
  detect_os
  setup_homebrew
  setup_symlinks
  setup_skills
  setup_halloy_themes
  install_packages
  setup_touchid
  if [[ -f "$HOME/.zshrc" ]]; then
    # shellcheck disable=SC1090
    source "$HOME/.zshrc" 2>/dev/null || true
  fi
  echo ""
  print_success "Setup complete"
  echo ""
  echo "Next steps:"
  echo "  1. Restart your terminal or run: source ~/.zshrc"
  if [[ "$OS" == "macos" ]]; then
    echo "  2. Run ya pkg install for Yazi plugins"
  fi
  echo ""
}

if [[ "${1:-}" == "skills" ]]; then
  setup_skills
  exit 0
fi

main "$@"