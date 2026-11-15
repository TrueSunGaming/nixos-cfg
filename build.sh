#!/usr/bin/env bash

git add .
sudo nix run nixpkgs#nixos-rebuild -- build-vm --flake .#test-vm
./result/bin/run-nixos-vm