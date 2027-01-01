set -gx LANG en_US.UTF-8
set fish_greeting ""

set -gx XDG_CONFIG_HOME $HOME/.config

# theme
set -g theme_color_scheme terminal-light
set -g fish_prompt_pwd_dir_length 1
set -g theme_display_user yes
set -g theme_hide_hostname no
set -g theme_hostname always
set -g fish_color_command blue

# aliases
alias la "ls -A"
alias ll "ls -l"
alias lla "ll -A"
alias g git
alias c claude
alias claude-yolo "claude --dangerously-skip-permissions"
alias pn pnpm
alias cz chezmoi

set -gx EDITOR nvim

fish_add_path -g ~/bin ~/.local/bin

set -l root_path (dirname (status --current-filename))

switch (uname)
    case Darwin
        source $root_path/config-mac.fish
    case Linux
        source $root_path/config-linux.fish
end

# fzf.fish
set -g FZF_PREVIEW_FILE_CMD "bat --style=numbers --color=always --line-range :500"
set -g FZF_LEGACY_KEYBINDINGS 0
set -g FZF_ENABLE_OPEN_PREVIEW 1

# Docker
if type -q docker
    set -gx DOCKER_BUILDKIT 1
    set -gx COMPOSE_DOCKER_CLI_BUILD 1
end

# mise
if type -q mise
    command mise activate fish | source
end

# Go
if type -q go
    set -gx GOPATH $HOME/.go
    fish_add_path -g $GOPATH/bin
end

# npm
set -l npm_bin_path $HOME/.npm/bin
if test -d $npm_bin_path
    fish_add_path -g $npm_bin_path
end

# Rust
set -l rust_include $HOME/.cargo/env.fish
if test -r $rust_include
    source $rust_include
else
    fish_add_path -g $HOME/.cargo/bin
end

# Python
set -l python_venv_path $HOME/.venv
if test -d $python_venv_path/bin
    set -gx VIRTUAL_ENV $python_venv_path
    fish_add_path -g $python_venv_path/bin
end

# Aqua
if type -q aqua
    fish_add_path -g (aqua root-dir)/bin
end

# Lean
set -l lean_path $HOME/.elan
if test -d $lean_path
    fish_add_path -g $lean_path/bin
end

command -qv nvim && alias vim nvim

if type -q eza
    alias ll "eza -l -g --icons=auto"
    alias lla "ll -a"
end

if type -q bat
    alias bat "bat --theme \"Solarized (light)\""
    alias less bat
end

set -l local_config $root_path/config-local.fish
if test -f $local_config
    source $local_config
end
