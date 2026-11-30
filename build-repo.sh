#!/bin/bash
set -e
cd "$(dirname "$0")/docs"

rm -f Packages Packages.gz Release Release.gpg InRelease

apt-ftparchive packages pool > Packages
gzip -k -f Packages

apt-ftparchive \
  -o APT::FTPArchive::Release::Origin="ElevateOS" \
  -o APT::FTPArchive::Release::Label="ElevateOS" \
  -o APT::FTPArchive::Release::Suite="./" \
  -o APT::FTPArchive::Release::Architectures="amd64 all" \
  release . > Release

gpg --batch --yes --pinentry-mode loopback --passphrase '' \
  --digest-algo SHA256 -u "ElevateOS Archive Key" -abs -o Release.gpg Release
gpg --batch --yes --pinentry-mode loopback --passphrase '' \
  --digest-algo SHA256 -u "ElevateOS Archive Key" --clearsign -o InRelease Release

echo "APT repository rebuilt and signed in docs/"
