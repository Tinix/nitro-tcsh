<p align="center">
  <img src="docs/banner.png" alt="nitro-tcsh" width="600">
</p>

# nitro-tcsh

A framework for tcsh, with themes and plugins.
> Work in progress.

nitro-tcsh is a lightweight framework for the tcsh shell, inspired by Oh My Zsh.
It brings themes, plugins and handy completions to tcsh, the default root shell on FreeBSD.

## Features

- Themes for your prompt, with Nerd Font icons
- Plugins: aliases, git info and completions for pkg, service, sysrc and zfs
- A `nitro` command to manage everything
- Pure tcsh, no extra dependencies

## Installation

~~~
git clone https://github.com/Tinix/nitro-tcsh.git ~/.nitro
~/.nitro/install.sh
~~~

## Configuration

Add these lines to your `~/.tcshrc`. Set the theme and the plugins **before** the `source` line, because Nitro loads them when it starts:

    setenv NITRO_HOME ~/.nitro
    set NITRO_THEME = bat-dark
    set NITRO_PLUGINS = (git z)
    source $NITRO_HOME/nitro.tcsh

After a change, reload it with `source ~/.tcshrc`.

## Plugins

- **git:** short aliases such as `gst`, `gaa`, `gc`, `gp` and `glog`.
- **z:** jump to a directory by name. `z nitro` goes to the closest folder whose name starts with `nitro`.

Then open a new terminal, or run:

~~~
source ~/.tcshrc
~~~

## Usage

~~~
nitro theme bat-dark
nitro plugins
~~~

## License

BSD 3-Clause © 2026 Daniel Tinivella. See [LICENSE](LICENSE).
