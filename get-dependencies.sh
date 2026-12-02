#!/bin/sh

set -eu

ARCH=$(uname -m)

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm \
  clang \
  cmake \
  freetype2 \
  libpulse \
  libxrandr \
  ninja \
  python \
  python-markupsafe \
  rustc \
  vulkan-headers

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

# Comment this out if you need an AUR package
make-aur-package dusklight

mkdir ./AppDir/bin
cd ./AppDir/bin
mv ./AppDir/share/dusklight/res ./AppDir/bin

