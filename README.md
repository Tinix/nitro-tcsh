<p align="center">
  <img src="docs/banner.png" alt="nitro-tcsh" width="600">
</p>

# nitro-tcsh

A framework for tcsh, with themes and plugins.

> Work in progress.

nitro-tcsh is a lightweight framework for the tcsh shell, inspired by Oh My Zsh.
It brings themes and plugins to tcsh.

## Features

- Themes for your prompt, with Nerd Font icons
- Plugins: git aliases and a `z` command to jump between directories

## Requirements

- tcsh
- git
- A Nerd Font in your terminal, for the icons

## Installation

~~~
git clone https://github.com/Tinix/nitro-tcsh.git ~/.nitro
~~~

## Configuration

Add these lines to your `~/.tcshrc`. Set the theme and the plugins **before** the `source` line, because Nitro loads them when it starts:

    setenv NITRO_HOME ~/.nitro
    set NITRO_THEME = bat-dark
    set NITRO_PLUGINS = (git z)
    source $NITRO_HOME/nitro.tcsh

Then open a new terminal, or run:

~~~
source ~/.tcshrc
~~~

## Themes

- **nitro:** two-line prompt with the OS icon, your user, the current directory and the git branch.
- **bat-dark:** Powerline-style blocks in black, grey and yellow.

## Plugins

- **git:** short aliases such as `gst`, `gaa`, `gc`, `gp` and `glog`.
- **z:** jump to a directory by name. `z nitro` goes to the closest folder whose name starts with `nitro`. It uses a small `sh` helper script.

## License

BSD 3-Clause © 2026 Daniel Tinivella. See [LICENSE](LICENSE).
