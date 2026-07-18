#!/bin/sh

set -eu

export GIT_CEILING_DIRECTORIES="/github/workspace"

export ABUILD_USERDIR="$HOME/.abuild"
mkdir -p "$ABUILD_USERDIR"
echo "$GITHUB_WORKSPACE/key" | abuild-keygen
echo PACKAGER_PRIVKEY="$GITHUB_WORKSPACE/key" > "$ABUILD_USERDIR"/abuild.conf

cp "$GITHUB_WORKSPACE/key.pub" /etc/apk/keys

cd "$GITHUB_WORKSPACE/$INPUT_PACKAGE_PATH"

# Update the package version
sed -i "s/pkgver=.*/pkgver=$INPUT_RELEASE_VERSION/g" APKBUILD

# Reset pkgrel for the new version
sed -i "s/pkgrel=.*/pkgrel=0/g" APKBUILD

# Build the package
abuild -F checksum && abuild -F -r

packages_dir="${REPODEST:-$HOME/packages}"
if [ -n "${GITHUB_OUTPUT:-}" ]; then
  echo "packages_dir=$packages_dir" >> "$GITHUB_OUTPUT"
fi
