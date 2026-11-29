# Function to pipe the absolute path of the current directory to the clipboard
dirpath() {
  pwd | pbcopy
}

# Function to pipe the absolute path of the given file to the clipboard
filepath() {
  echo "$(cd "$(dirname "$1")" && pwd)/$(basename "$1")" | pbcopy
}

# Switches to a tmux session using fzf or will create it if it does not exist
tm() {
  [[ -n "$TMUX" ]] && change="switch-client" || change="attach-session"
  if [ $1 ]; then
    tmux $change -t "$1" 2>/dev/null || (tmux new-session -d -s $1 && tmux $change -t "$1"); return
  fi
  session=$(tmux list-sessions -F "#{session_name}" 2>/dev/null | fzf --exit-0) && \
             tmux $change -t "$session" || echo "No sessions found."
}

lightmode() {
  case "$(uname -s)" in
    Darwin)
      osascript -l JavaScript -e "Application('System Events').appearancePreferences.darkMode = false" &> /dev/null
      ;;
    Linux)
      if command -v gsettings >/dev/null 2>&1; then
        gsettings set org.gnome.desktop.interface color-scheme prefer-light
      fi
      ;;
  esac
}

darkmode() {
  case "$(uname -s)" in
    Darwin)
      osascript -l JavaScript -e "Application('System Events').appearancePreferences.darkMode = true" &> /dev/null
      ;;
    Linux)
      if command -v gsettings >/dev/null 2>&1; then
        gsettings set org.gnome.desktop.interface color-scheme prefer-dark
      fi
      ;;
  esac
}

# Open Neovim directly in diffview. Pass rev/options through if needed.
#   vd              -> working tree changes
#   vd --cached     -> staged changes
#   vd HEAD~3       -> diff against a revision
vd() {
  nvim -c "DiffviewOpen $*"
}
