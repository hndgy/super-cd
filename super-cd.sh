cd() {
  if [ $# -eq 0 ]; then
    builtin cd "$HOME"
    return
  fi

  if [ "$1" = "-" ] || [ -d "$1" ]; then
    builtin cd "$@"
    return
  fi

  if [ -e "$1" ]; then
    echo "super-cd: '$1' exists but is not a directory"
    return 1
  fi

  printf "Directory '%s' does not exist. Create it? [y/N] " "$1"
  read -r reply
  if [ "$reply" = "y" ] || [ "$reply" = "Y" ] || [ "$reply" = "yes" ]; then
    mkdir -p "$1" && builtin cd "$1"
  else
    return 1
  fi
}
