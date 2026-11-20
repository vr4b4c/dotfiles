for identity in $HOME/.ssh/*{{_,-}{rsa,ed25519},.pem}(N); do
  ssh-add $identity > /dev/null 2>&1
done
unset identity

if (( $+commands[fnm] )); then
  eval "$(fnm completions --shell zsh)"
  eval "$(fnm env --use-on-cd --shell zsh --version-file-strategy=recursive)"
fi
