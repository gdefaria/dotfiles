setopt histignorealldups sharehistory

# Use modern completion system
autoload -U compinit
compinit

# History setup 
HISTSIZE=100
SAVEHIST=100
HISTFILE=~/.zsh_history

# Make zsh autocomplete with up arrow
autoload -Uz history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey "$terminfo[kcuu1]" history-beginning-search-backward-end
bindkey "$terminfo[kcud1]" history-beginning-search-forward-end

# Use ctrl to skip words
bindkey '^[[1;5D' backward-word   # Ctrl+Left
bindkey '^[[1;5C' forward-word    # Ctrl+Right

# Never beep
setopt NO_BEEP

# Emulate bash prompt (I like it)
PS1='%F{2}%n@%m%f:%F{4}%~%f$ '

# Paths
export PATH=$PATH:/usr/local/go/bin

# Alias
alias ghkey="ssh-add ~/.ssh/github"
alias clip="xclip -selection clipboard"
