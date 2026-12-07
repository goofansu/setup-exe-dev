#!/usr/bin/env bash
set -euo pipefail

# Install the latest Node.js LTS release for Pi packages and skills.
export PATH="$HOME/.local/bin:$PATH"
SETUP_NODE_DIR="$HOME/node"

rm -rf "$SETUP_NODE_DIR"
uvx nodeenv -n lts "$SETUP_NODE_DIR"

mkdir -p "$HOME/.local/bin"
for executable in node npm npx; do
	ln -sfn "$SETUP_NODE_DIR/bin/$executable" "$HOME/.local/bin/$executable"
done
hash -r

# Report the active versions.
node --version
npm --version

# Use exe.dev LLM integrations by default on new VMs.
mkdir -p "$HOME/.pi/agent"
printf '%s\n' '{"version":1,"useExeIntegration":true}' > "$HOME/.pi/agent/exe-dev-llm-integration.json"

# Install Pi packages.
pi install npm:@goofansu/pi-stuff
pi install npm:@goofansu/pi-web

# Install Pi skills.
npx --yes skills add https://github.com/mattpocock/skills/tree/v1.3.2/skills/engineering -a pi -g -y
npx --yes skills add https://github.com/mattpocock/skills/tree/v1.3.2/skills/productivity -a pi -g -y
npx --yes skills add mitsuhiko/agent-stuff -s librarian -a pi -g -y

printf '%s\n' 'Setup complete.'
