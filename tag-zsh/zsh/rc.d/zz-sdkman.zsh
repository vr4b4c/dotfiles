# Named zz- so it loads after other rc.d files: SDKMAN prepends candidate
# bins to PATH and should win over anything else that adds java/gradle/etc.
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"
