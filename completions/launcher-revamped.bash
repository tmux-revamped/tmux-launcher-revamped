# shellcheck shell=bash

_launcher_revamped_reply() {
  local words
  words=$(compgen "$@") || :
  IFS=$'\n' read -r -d '' -a COMPREPLY <<<"${words}" || :
}

_launcher_revamped() {
  local cur prev
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD - 1]}"

  case "${prev}" in
  --theme)
    _launcher_revamped_reply -W "kodougu catppuccin-mocha catppuccin-latte dracula nord gruvbox tokyo-night mono" -- "${cur}" || :
    return
    ;;
  --skip-missing)
    _launcher_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --apps | --menu-key | --picker-key | --marker | --max-depth)
    return
    ;;
  *) ;;
  esac

  _launcher_revamped_reply -W "apply list launch pick launch-picked doctor version help --json --theme --apps --menu-key --picker-key --marker --max-depth --skip-missing" -- "${cur}" || :
}

complete -F _launcher_revamped launcher-revamped
