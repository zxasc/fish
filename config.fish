if status is-interactive
	echo "siema eniu"
# Commands to run in interactive sessions can go here
end

fish_config theme choose "Rosé Pine Moon"
rose_pine_tide moon

set -gx PATH $PATH /Users/pawel/.lmstudio/bin
set -gx DOTNET_ROOT /opt/homebrew/Cellar/dotnet/10.0.105/libexec

alias gp="git pull"
alias gca="git commit --amend --no-edit"
alias gri="git rebase -i origin"

# ls -> eza
alias ls="eza -bF --icons --git"
alias la="eza -la --icons --group-directories-first --git"
alias ll="eza -lbGF --icons --git"
alias llm="eza -lbGd --icons --git --sort=modified"
alias lt="eza --tree --icons --level=2"

# cat -> bat
alias cat="bat --paging=never"

# find -> fd
alias find="fdfind"
alias fd="fdfind"

zoxide init fish --cmd cd | source
