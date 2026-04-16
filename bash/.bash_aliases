# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

alias arm-none-eabi-gdb='cgdb -d arm-none-eabi-gdb -- '
alias google-chrome='google-chrome-stable --touch-devices=32 --force-dark-mode'
alias google-chrome-stable='google-chrome-stable --touch-devices=32 --force-dark-mode'
alias spotify='/usr/bin/spotify --force-device-scale-factor=1.5'
alias logisim='java -jar ~/programs/logisim-generic-2.7.1.jar'
alias bash_priv="bash --rcfile <(echo '. ~/.bashrc; unset HISTFILE')"
alias bazel="bazelisk"
alias mp="cd ~/projects/monopi"
alias precommit-range="!f() { git rebase -x 'pre-commit run --from-ref HEAD~ --to-ref HEAD' \"$1\"; }; f" 
