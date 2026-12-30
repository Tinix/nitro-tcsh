# nitro-tcsh: main loader
if (! $?NITRO_HOME) setenv NITRO_HOME "$HOME/.nitro"
if (! $?NITRO_THEME) set NITRO_THEME = nitro
if (! $?NITRO_PLUGINS) set NITRO_PLUGINS = (git)

foreach _plugin ($NITRO_PLUGINS)
  if (-r "$NITRO_HOME/plugins/$_plugin.tcsh") source "$NITRO_HOME/plugins/$_plugin.tcsh"
end

if (-r "$NITRO_HOME/themes/$NITRO_THEME.tcsh") then
  alias precmd "source $NITRO_HOME/themes/$NITRO_THEME.tcsh"
endif
