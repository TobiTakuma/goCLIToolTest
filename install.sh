#!/bin/bash

# If no version is specified, fetch the latest version from GitHub Releases.
if [ -z "$1" ]; then
  VERSION=$(curl -s https://api.github.com/repos/TobiTakuma/goCLIToolTest/releases/latest | grep -o '"tag_name": *"[^"]*"' | sed 's/"tag_name": *"//' | sed 's/"//')
  if [ -z "$VERSION" ]; then
    echo "Failed to fetch the latest version."
    exit 1
  fi
else
  VERSION=$1
fi

OS=$(uname -s)
ARCH=$(uname -m)
URL="https://github.com/TobiTakuma/goCLIToolTest/releases/download/${VERSION}/goCLIToolTest_${OS}_${ARCH}.tar.gz"

echo "Start to install. VERSION=$VERSION, OS=$OS, ARCH=$ARCH"
echo "Download URL=$URL"

TMP_DIR=$(mktemp -d)
curl -L $URL -o $TMP_DIR/goCLIToolTest.tar.gz
tar -xzvf $TMP_DIR/goCLIToolTest.tar.gz -C $TMP_DIR
sudo mv $TMP_DIR/goCLIToolTest /usr/local/bin/goCLIToolTest
sudo chmod +x /usr/local/bin/goCLIToolTest

rm -rf $TMP_DIR

if [ -f "/usr/local/bin/goCLIToolTest" ]; then
  echo "[SUCCESS] goCLIToolTest $VERSION installed to /usr/local/bin"
else
  echo "[FAIL] Installation failed."
fi
