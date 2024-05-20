# Installs vscode-helix extension locally.

set -e

cd "$(dirname "$0")"
# Only init on first run; don't clobber an existing checkout/branch
if [ ! -e vscode-helix/.git ]; then
    git submodule update --init vscode-helix
fi
cd vscode-helix
npm install
npx @vscode/vsce package # produces vscode-helix-*.vsix
code --install-extension vscode-helix-*.vsix --force
