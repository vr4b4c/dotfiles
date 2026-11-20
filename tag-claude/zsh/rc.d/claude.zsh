export PATH="$HOME/.local/bin:$PATH"

alias claude='echo "use claude-[infinum|vrabac]"'

claude-infinum () {
  CLAUDE_CONFIG_DIR=~/.claude-infinum \
    command claude "$@"
}

claude-vrabac () {
  CLAUDE_CONFIG_DIR=~/.claude-vrabac \
    command claude "$@"
}
