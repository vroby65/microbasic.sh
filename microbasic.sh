# microbasic.sh - BASIC-like commands case-insensitive

INKC=7   # bianco (foreground)
PAPERC=0 # nero (background)

cls()    { echo -ne "\e[2J\e[H"; }
locate() { echo -ne "\e[${2};${1}H"; }
print()  { echo -e "\e[3${INKC};4${PAPERC}m$*\e[0m"; }
print_() { echo -ne "\e[3${INKC};4${PAPERC}m$*\e[0m"; }
input() { echo -ne "\e[3${INKC};4${PAPERC}m$1\e[0m " >&2; IFS= read -r REPLY; echo "$REPLY";}

INK()    { INKC="$1"; }
PAPER()  { PAPERC="$1"; }
ink()    { INKC="$1"; }
paper()  { PAPERC="$1"; }
hide()   { echo -ne "\e[?25l"; }
show()   { echo -ne "\e[?25h"; }


# case-insensitive commands
command_not_found_handle() {
  cmd=$(echo "$1" | tr '[:upper:]' '[:lower:]')
  if declare -F "$cmd" >/dev/null; then
    shift
    "$cmd" "$@"
  else
    echo "Syntax error: $cmd" >&2
    return 127
  fi
}

