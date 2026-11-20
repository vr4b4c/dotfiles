# Docker Desktop CLI completions
fpath=($HOME/.docker/completions $fpath)
autoload -Uz compinit
compinit

alias sourcetree='/Applications/Sourcetree.app/Contents/Resources/stree'

eval "$(fnm env --use-on-cd)"
