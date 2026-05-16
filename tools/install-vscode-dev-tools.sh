#!/usr/bin/env bash
set -euo pipefail

local_root="$HOME/.local"
bin_dir="$local_root/bin"
opt_dir="$local_root/opt"
download_dir="$local_root/downloads"
vscode_bin="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"

mkdir -p "$bin_dir" "$opt_dir" "$download_dir"
export PATH="$bin_dir:$PATH"

if [ -x "$vscode_bin" ]; then
  ln -sf "$vscode_bin" "$bin_dir/code"
fi

install_node() {
  local shasums node_line node_file node_dir
  if [ -x "$bin_dir/node" ] && [ -x "$bin_dir/npm" ]; then
    return 0
  fi

  shasums="$download_dir/node-SHASUMS256.txt"
  curl -fL "https://nodejs.org/dist/latest-v24.x/SHASUMS256.txt" -o "$shasums"
  node_line="$(awk '/darwin-x64.tar.gz$/ { print; exit }' "$shasums")"
  node_file="$(printf '%s\n' "$node_line" | awk '{ print $2 }')"
  node_dir="${node_file%.tar.gz}"

  curl -fL "https://nodejs.org/dist/latest-v24.x/$node_file" -o "$download_dir/$node_file"
  (cd "$download_dir" && printf '%s\n' "$node_line" | shasum -a 256 -c -)

  tar -xzf "$download_dir/$node_file" -C "$opt_dir"
  ln -sfn "$opt_dir/$node_dir" "$opt_dir/node"
  ln -sf "$opt_dir/node/bin/node" "$bin_dir/node"
  ln -sf "$opt_dir/node/bin/npm" "$bin_dir/npm"
  ln -sf "$opt_dir/node/bin/npx" "$bin_dir/npx"
  ln -sf "$opt_dir/node/bin/corepack" "$bin_dir/corepack"
}

install_gh() {
  local latest_url version plain file checksum_file root_dir
  if [ -x "$bin_dir/gh" ]; then
    return 0
  fi

  latest_url="$(curl -fsSIL -o /dev/null -w '%{url_effective}' https://github.com/cli/cli/releases/latest)"
  version="${latest_url##*/}"
  plain="${version#v}"
  file="gh_${plain}_macOS_amd64.zip"
  checksum_file="gh_${plain}_checksums.txt"
  root_dir="gh_${plain}_macOS_amd64"

  curl -fL "https://github.com/cli/cli/releases/download/$version/$file" -o "$download_dir/$file"
  curl -fL "https://github.com/cli/cli/releases/download/$version/$checksum_file" -o "$download_dir/$checksum_file"
  (cd "$download_dir" && grep "  $file\$" "$checksum_file" | shasum -a 256 -c -)

  unzip -q -o "$download_dir/$file" -d "$opt_dir"
  ln -sfn "$opt_dir/$root_dir" "$opt_dir/gh"
  ln -sf "$opt_dir/gh/bin/gh" "$bin_dir/gh"
}

install_jq() {
  if [ -x "$bin_dir/jq" ]; then
    return 0
  fi

  curl -fL "https://github.com/jqlang/jq/releases/latest/download/jq-macos-amd64" -o "$bin_dir/jq"
  chmod 755 "$bin_dir/jq"
}

ensure_path_block() {
  local profile="$1"
  local block_start="# VS Code dev tools PATH"
  touch "$profile"
  if ! grep -q "$block_start" "$profile"; then
    {
      printf '\n%s\n' "$block_start"
      printf 'export PATH="$HOME/.local/bin:$PATH"\n'
    } >> "$profile"
  fi
}

install_vscode_extensions() {
  if [ ! -x "$vscode_bin" ]; then
    return 0
  fi

  ulimit -n 4096 2>/dev/null || true
  local extensions=(
    "ms-python.python"
    "ms-python.vscode-pylance"
    "dbaeumer.vscode-eslint"
    "esbenp.prettier-vscode"
    "github.vscode-pull-request-github"
    "ms-azuretools.vscode-docker"
    "ms-vscode.cpptools"
    "editorconfig.editorconfig"
  )

  local ext
  for ext in "${extensions[@]}"; do
    "$vscode_bin" --install-extension "$ext" --force
  done
}

install_node
install_gh
install_jq
ensure_path_block "$HOME/.bash_profile"
ensure_path_block "$HOME/.bashrc"
ensure_path_block "$HOME/.zprofile"
ensure_path_block "$HOME/.zshrc"
install_vscode_extensions

"$bin_dir/node" --version
"$bin_dir/npm" --version
"$bin_dir/gh" --version
"$bin_dir/jq" --version
"$bin_dir/code" --version
