# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/pawel/.docker/bin"
# End of Docker Desktop section.

if status is-interactive
	echo "siema eniu"
# Commands to run in interactive sessions can go here
end

fish_config theme choose "Sakura Light"
sakura_tide light

set -gx PATH $PATH /Users/pawel/.lmstudio/bin
set -gx DOTNET_ROOT /opt/homebrew/Cellar/dotnet/10.0.105/libexec

alias gs="git switch"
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
alias find="fd"
alias fd="fd"

# kube
alias k="kubectl"
alias kq="kubectl -n k8squest"

zoxide init fish --cmd cd | source

# opencode
fish_add_path /Users/pawel/.opencode/bin


# Added by Antigravity CLI installer
set -gx PATH "/Users/pawel/.local/bin" $PATH

# pnpm
set -gx PNPM_HOME '/Users/pawel/Library/pnpm'
if test "$PATH[1]" != "$PNPM_HOME/bin"
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end

if status is-interactive
    atuin init fish | source
end
