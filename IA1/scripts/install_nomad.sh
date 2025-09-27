#!/usr/bin/env bash
set -euo pipefail
VERSION=${1:-1.6.7}
echo "Installing Nomad ${VERSION}..."
wget https://releases.hashicorp.com/nomad/${VERSION}/nomad_${VERSION}_linux_amd64.zip
unzip nomad_${VERSION}_linux_amd64.zip
sudo mv nomad /usr/local/bin/nomad
nomad version
