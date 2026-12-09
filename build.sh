#!/usr/bin/env bash

set -e

git add .
sudo nix run nixpkgs#nixos-rebuild -- build-vm --flake .#test-vm
# sudo nix run nixpkgs#nixos-rebuild -- build-vm-with-bootloader --flake .#test-vm
# rm -f *.qcow2 *.fd
./result/bin/run-nixos-vm
# rm -f *.qcow2 *.fd