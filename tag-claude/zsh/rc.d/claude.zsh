export PATH="$HOME/.local/bin:$PATH"

alias claude='echo "use claude-[infinum|vrabac]"'

claude-infinum () {
  CLAUDE_CONFIG_DIR=~/.claude-infinum \
    command claude "$@"
}

claude-vrabac () {
  CLAUDE_CONFIG_DIR=~/.claude-vrabac \
    OTEL_EXPORTER_OTLP_HEADERS="Authorization=Basic ${CLAUDE_VRABAC_OTEL_EXPORTER_OTLP_AUTH}" \
    command claude \
      --mcp-config ~/.claude-vrabac/mcp.json \
      "$@"
}
