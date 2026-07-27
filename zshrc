export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
eval "$(starship init zsh)"
bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward

export EZA_CONFIG_DIR="$HOME/.config/eza"

alias ls='eza --icons --color=always --group-directories-first'
alias ll='eza -alF --icons --color=always --group-directories-first'
alias la='eza -a --icons --color=always --group-directories-first'
alias l='eza -F --icons --color=always --group-directories-first'
alias l.='eza -a | egrep "^\."'

# Estado de salida del último comando y restauración de Starship
LAST_EXIT_CODE=0
precmd() {
    LAST_EXIT_CODE=$?
    PROMPT="$(starship prompt)"
}

# Margen antes de la ejecución de cada comando
preexec() {
    echo ""
}

# Transient prompt (Directorio + línea gris + hora + status de error en ❯)
transient-prompt-finish() {
    local time_str="$(date +%H:%M)"
    local pwd_expanded="${(%)pwd_str:-${(%):-%~}}"
    local left_plain=" lucasprovenzano ${pwd_expanded} "
    local right_plain=" ${time_str}"
    local left_len=$(( 19 + ${#pwd_expanded} ))
    local right_len=${#right_plain}
    local fill_len=$(( COLUMNS - left_len - right_len - 1 ))
    local fill=""
    if (( fill_len > 0 )); then
        fill="${(l:${fill_len}::─:)}"
    fi
    local symbol_color="%F{8}"
    if (( LAST_EXIT_CODE != 0 )); then
        symbol_color="%F{red}"
    fi
    PROMPT=$'\n'"%F{8}${left_plain}${fill}${right_plain}"$'\n'"  ${symbol_color}❯%f "
    RPROMPT=""
    zle .reset-prompt
}
zle -N zle-line-finish transient-prompt-finish

# Plugins de Zsh
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
