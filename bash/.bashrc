#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

__prompt_with_exit_status() {
    local exit_status=$?
    if [ $exit_status -eq 0 ]; then
        # 正常終了は緑
        PS1="\[\e[32m\][0]\[\e[0m\] \u@\h:\w\$ "
    else
        # エラーは赤
        PS1="\[\e[31m\][${exit_status}]\[\e[0m\] \u@\h:\w\$ "
    fi
}

PROMPT_COMMAND=__prompt_with_exit_status


# Added by Antigravity CLI installer
export PATH="/home/tozaki/.local/bin:$PATH"
