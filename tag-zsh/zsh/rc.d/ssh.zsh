# Load SSH identities into the agent
for identity in $HOME/.ssh/*{{_,-}{rsa,ed25519},.pem}(N); do
  ssh-add $identity > /dev/null 2>&1
done
unset identity
