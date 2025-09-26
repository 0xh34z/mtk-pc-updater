#!/bin/bash

GITHUB_DIR="Desktop/mtk-client" 

sudo apt update
sudo apt upgrade -y
sudo apt dist-upgrade -y
sudo apt full-upgrade -y
sudo apt --fix-broken install -y
sudo apt --fix-missing install -y
sudo apt autoremove -y
sudo apt autoclean -y

if [ -d "$GITHUB_DIR" ]; then
  cd "$GITHUB_DIR" || exit

  git pull
