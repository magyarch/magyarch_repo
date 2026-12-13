#!/usr/bin/env bash
set -e

# A scripttel megegyező mappában (x86_64/) dolgozunk
cd "$(dirname "$0")"

# Régi adatbázis törlése
rm -f magyarch_repo.db* magyarch_repo.files*

echo "repo-add"
repo-add magyarch_repo.db.tar.gz *.pkg.tar.zst

# Symlinkek helyett valódi másolat (a GitHub Pages nem szolgálja ki a symlinkeket)
cp -f --remove-destination magyarch_repo.db.tar.gz magyarch_repo.db
cp -f --remove-destination magyarch_repo.files.tar.gz magyarch_repo.files

# Jekyll feldolgozás kikapcsolása a repo gyökerében
touch ../.nojekyll

echo "####################################"
echo "Repo Updated!!"
echo "####################################"
