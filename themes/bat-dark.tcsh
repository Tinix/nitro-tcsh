# nitro-tcsh theme: bat-dark

set _e = "`printf '\033'`"
set _sep = "`printf '\356\202\260'`"
set _reset = "%{${_e}[0m%}"

set _os = "`uname -s`"
switch ("$_os")
  case FreeBSD:
    set _icon = "`printf '\357\214\214'`"
    breaksw
  case Linux:
    set _icon = "`printf '\357\205\274'`"
    breaksw
  case Darwin:
    set _icon = "`printf '\357\205\271'`"
    breaksw
  default:
    set _icon = ""
endsw

set _git_icon = "`printf '\356\234\245'`"
set _branch = "`sh -c 'git rev-parse --abbrev-ref HEAD 2>/dev/null'`"

set _user = "%{${_e}[40;33m%} ${_icon} %n "
set _dir  = "%{${_e}[100;30m%}${_sep}%{${_e}[100;97m%}%~ "

if ("$_branch" != "") then
  set _git = "%{${_e}[43;90m%}${_sep}%{${_e}[43;30m%} ${_git_icon} ${_branch} %{${_e}[49;33m%}${_sep}"
else
  set _git = "%{${_e}[49;90m%}${_sep}"
endif

set prompt = "${_user}${_dir}${_git}${_reset}%{${_e}[33m%}${_reset} "
