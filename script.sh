#!/bin/bash

GITHUB_DIR="/home/user/Desktop/mtkclient"

# Display ASCII art
cat << "EOF"
 ___  ___ ______ __ __     __    ___ ____  __ ____  ______
 ||\\//|| | || | || //    (( \  //   || \\ || || \\ | || |
 || \/ ||   ||   ||<<      \\  ((    ||_// || ||_//   ||  
 ||    ||   ||   || \\    \_))  \\__ || \\ || ||      ||  
                                                          
EOF

sudo apt update
sudo apt upgrade -y
sudo apt dist-upgrade -y
sudo apt full-upgrade -y
sudo apt --fix-broken install -y
sudo apt --fix-missing install -y
sudo apt autoremove -y
sudo apt autoclean -y

cd "$GITHUB_DIR"
git pull

cd
cd "$GITHUB_DIR"
. ~/.venv/bin/activate
pip3 install -r requirements.txt
pip3 install .
python3 mtk_gui.py