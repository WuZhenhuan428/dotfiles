# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
#[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias dir='dir --color=auto'
    alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -laFh --group-directories-first'
alias la='ls -A'
alias l='ls -CF'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

alias cls='clear'
alias apt='PAGER= apt'

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi


case "$XDG_SESSION_TYPE" in
    wayland)
        echo "Running in wayland."
        export XMODIFIERS=@im=fcitx
        export QT_IMPUT_MODULE=fcitx
        export LC_CTYPE="zh_CN.UTF-8"
        # then add software args here
        alias code="code --enable-platform=wayland --enable-wayland-ime --wayland-text-input-version=3"
        alias qq="qq --ozone-platform-hint=auto --enable-wayland-ime"
        alias vivaldi="vivaldi --enable-platform=wayland --enable-wayland-ime --wayland-text-input-version=3"
        alias cb="wl-copy" # clipboard on wayland
        ;;
    x11)
        echo "Running on x11."
        export XMODIFIERS=@im=fcitx
        export GTK_IM_MODULE=fcitx
        export QT_IM_MODULE=fcitx
        alias cb="xsel -b" # clipbarod on x11, '-b' -> system clipboard
        ;;
    tty)
        echo "Running in TTY."
        ;;
    *)
        echo "Unknown sesstion type: $XDG_SESSION_TYPE"
        echo "Use default config as x11"
        export XMODIFIERS=@im=fcitx
        export GTK_IM_MODULE=fcitx
        export QT_IM_MODULE=fcitx
        ;;
esac

export SYSTEMD_EDITOR=vim


eval "$(~/.local/bin/oh-my-posh --init --shell bash --config /home/wuzhenhuan/.cache/oh-my-posh/themes/amro.omp.json)"

export PATH=$PATH:/home/wuzhenhuan/.local/bin
export PATH=$PATH:/home/wuzhenhuan/Qt/Tools/QtCreator/bin:
export PATH=$PATH:/home/wuzhenhuan/Qt/Tools/QtDesignStudio/bin
export PATH=$PATH:/opt/rv32gc-ilp32d/bin
export PATH=$PATH:/opt/riscv-isa-sim/bin
export PATH=$PATH:/opt/sail/bin
export PATH=$PATH:/opt/oss-cad-suite/bin
export PATH=$PATH:/home/wuzhenhuan/.local/share/yabridge

export STM32_PRG_PATH=/home/wuzhenhuan/STM32CubeProgrammer/bin

export HISTIGNORE="ls:ll:l:la:clear:cls:kd:fastfetch"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
