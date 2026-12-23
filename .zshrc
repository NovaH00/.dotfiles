setopt LOCAL_OPTIONS
zstyle ':completion:*' matcher-list ''
fpath+=~/.zfunc; autoload -Uz compinit; compinit

$HOME/src/programming/lhu-calendar/dist/calen view 124000095

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
#export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  zsh-completions
  zsh-autosuggestions
  zsh-syntax-highlighting
)


source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
# End of lines configured by zsh-newuser-install

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export TERM=xterm-256color

# Send keys through ibus in kitty on X11 (Vietnamese input).
export GLFW_IM_MODULE=ibus

# Local binaries
export PATH="$HOME/.local/share/nvim/mason/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.npm-global/bin:$PATH"

# Go
export PATH="$PATH:/usr/local/go/bin"
export GOPATH="$HOME/.local/share/go"
export GOBIN="$HOME/.local/share/go/bin"
export PATH="$GOBIN:$PATH"

# Cuda toolkit
export PATH="/usr/local/cuda/bin:$PATH"
# export LD_LIBRARY_PATH="/usr/local/cuda/lib64:$LD_LIBRARY_PATH"

# Neovim
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export EDITOR="/opt/nvim-linux-x86_64/bin/nvim"

# Huggingface cache
export HF_HOME="$HOME/.cache/huggingface"

# llama.cpp
export PATH="$PATH:$HOME/src/thirdparty/llama.cpp/build/bin"
export LLAMA_CACHE="$HOME/.cache/huggingface/hub"

# whisper.cpp
export PATH="$PATH:$HOME/src/thirdparty/whisper.cpp/build/bin"

# mistral.rs
export PATH="$PATH:$HOME/src/thirdparty/mistral.rs"

# opencode
export PATH="$PATH:$HOME/.opencode/bin"

# Rust esp32 toolchains
export LIBCLANG_PATH="$HOME/.rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-20.1.1_20250829/esp-clang/lib"
export PATH="$PATH:$HOME/.rustup/toolchains/esp/xtensa-esp-elf/esp-15.2.0_20250920/xtensa-esp-elf/bin"

# Kotlin
export PATH="$PATH:$HOME/src/thirdparty/kotlinc/bin"

# Nim
export PATH="$PATH:$HOME/src/thirdparty/nim-2.2.10/bin"

# Erlang
export PATH="$PATH:$HOME/src/thirdparty/erlang-otp/bin"

# Android SDK
export ANDROID_HOME="$HOME/opt/android/sdk"
export ANDROID_NDK_ROOT="$ANDROID_HOME/ndk/30.0.16248370"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# User's aliases
# alias ls='eza -rlgh -s modified --smart-group --group-directories-first --time-style="+%d/%m/%y %H:%M:%S"'
alias ls='eza -lgh --smart-group --group-directories-first --time-style="+%d/%m/%y %H:%M:%S"'
alias lss='eza -rlgh -s modified --smart-group --group-directories-first --total-size --time-style="+%d/%m/%y %H:%M:%S"'
alias rm='print -rP "%F{red}rm is disabled.%f Use %F{green}trash-put%f instead. Bypass using %F{yellow}\\rm%f" >&2; false'

# User's commands
function cpo {
    {
        if [[ -t 0 ]]; then
            echo "Error: 'cpo' expects input from a pipe. Usage: command | cpo"
            return 1
        fi

        local content
        content=$(cat)

        echo -n "$content" | xclip -selection clipboard

        local count=$(echo -n "$content" | wc -m | tr -d '[:space:]')

        echo "Copied $count characters to clipboard."
    } 2>&1
}

function cpi {
    # 1. Detect tool and store ONLY the base command
    local paste_cmd
    local paste_args=()

    if command -v wl-paste >/dev/null 2>&1; then
        paste_cmd="wl-paste"
    elif command -v xclip >/dev/null 2>&1; then
        paste_cmd="xclip"
        paste_args=("-selection" "clipboard" "-o")
    else
        echo "Error: No clipboard utility found (need wl-clipboard or xclip)." >&2
        return 1
    fi

    # 2. Run the command with its arguments
    "$paste_cmd" "${paste_args[@]}"
    echo "\n"
}

function cpx {
    # 1. Get the command from the clipboard
    local cmd_to_run
    cmd_to_run=$(cpi)

    # 2. Safety check
    if [[ -z "$cmd_to_run" ]]; then
        echo "Error: Clipboard is empty." >&2
        return 1
    fi

    # 3. Print the warning in bold red
    echo -e "\e[1;31mWARNING: About to execute:\e[0m" >&2
    echo "  $cmd_to_run" >&2

    # 4. Prompt and wait for the user to type 'y' or 'n' AND press Enter
    echo -n "Execute this command? [y/N]: " >&2
    local confirm
    read confirm

    # 5. Check the result
    # We use [[ "$confirm" =~ ^[yY]$ ]] to match only 'y' or 'Y'
    if [[ "$confirm" =~ ^[yY]$ ]]; then
        echo "Executing..." >&2
        eval "$cmd_to_run"
    else
        echo "Aborted." >&2
        return 1
    fi
}

# record a binary execution and immediatly run gf2
function gf2-rr() {
    if [ -z "$1" ]; then
        echo "Usage: gf2-rr <path_to_binary> [arguments]"
        return 1
    fi
    pcores="$(cat /sys/devices/cpu_core/cpus)"
    taskset -c "$pcores" rr record "$@" && gf2 --rr-replay
}

LAST_CD_FILE="$HOME/.last_cd_dir"

function chpwd() {
    print -r -- "$PWD" > "$LAST_CD_FILE"
}

function cdl() {
    if [[ "$1" == "-h" || "$1" == "--help" ]]; then
        cat <<'EOF'
Usage: cdl [OPTIONS]

Jump to the last visited directory across terminal sessions.

Options:
  -h, --help    Show this help message

Examples:
  cdl           Jump to the last recorded directory
  cdl --help    Display this help message
EOF
        return 0
    fi

    if [[ ! -f "$LAST_CD_FILE" ]]; then
        echo "cdl: No previous directory recorded."
        return 1
    fi

    local dir
    dir="$(< "$LAST_CD_FILE")"

    if [[ ! -d "$dir" ]]; then
        echo "cdl: Directory no longer exists: $dir"
        return 1
    fi

    cd "$dir"
}

# Keybinds
bindkey '^E' forward-word
bindkey '^B' backward-word

# Show tmux session count as a p10k right-prompt segment.
# Silent when tmux is missing, when no server is running, or when there are 0 sessions.
function prompt_tmux_count() {
 (( $+commands[tmux] )) || return 0   # tmux not installed -> nothing
 local out
 out=$(tmux list-sessions 2>/dev/null) || return 0   # no server -> nothing
 local -a sessions=( ${(f)out} )    # split into non-empty lines
 (( $#sessions )) || return 0
 p10k segment -f cyan -t "tmux sessions: $#sessions"
}
typeset -ga POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS
POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS+=(tmux_count)
