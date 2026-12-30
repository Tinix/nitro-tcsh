# nitro-tcsh theme: nitro
# Fox-style two-line prompt with the intheloop arrow and Nerd Font icons.

set _e = "`printf '\033'`"
set _cyan    = "%{${_e}[36m%}"
set _white   = "%{${_e}[1;37m%}"
set _yellow  = "%{${_e}[33m%}"
set _red     = "%{${_e}[1;31m%}"
set _magenta = "%{${_e}[1;35m%}"
set _reset   = "%{${_e}[0m%}"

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
set _branch = "`git rev-parse --abbrev-ref HEAD |& grep -v fatal`"
if ("$_branch" != "") then
  set _branch = "${_cyan}-[${_yellow}${_git_icon} ${_branch}${_cyan}]"
endif

set prompt = "${_cyan}┌[${_red}${_icon} ${_white}%n${_cyan}]-(${_white}%~${_cyan})${_branch}\
${_cyan}└${_magenta}»${_reset} "
