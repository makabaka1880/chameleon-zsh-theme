function dashes {
  local python_env="${VIRTUAL_ENV:-$CONDA_DEFAULT_ENV}"
  if [[ -n "$python_env" && "$PS1" = \(* ]]; then
    echo $(( COLUMNS - ${#python_env} - 3 ))
  else
    echo $COLUMNS
  fi
}
function parse_git_branch() {
    git branch 2> /dev/null | sed -n -e 's/^\* \(.*\)/[\1]/p'
}
 

PROMPT="\${(l.\$(dashes)..-.)}"
RPROMPT="[%T]%F{100} %? %F{125}%~"
PROMPT+="
%F{075}╭─ %F{010}%n$reset_color@%F{220}%M %F{150}\$(parse_git_branch)
%F{075}╰─%F{fff} "
