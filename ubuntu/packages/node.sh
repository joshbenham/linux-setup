#!/bin/bash

ask_question " <- Do you want to install/update Node? [y|n] "

if said_yes ; then
    (set -o pipefail; curl -fsSL https://deb.nodesource.com/setup_24.x | sudo -E bash -) || return 1
    sudo apt-get install -y nodejs || return 1
    hash -r
fi


headline " -> Installing Node Packages"

packages=(

# TOOLS
# ------------------------

npm-check
gulp-cli@3
bower


# SYNTAX
# ------------------------

jshint
stylelint
postcss
eslint
eslint-plugin-vue

)

sudo npm -g install "${packages[@]}"
