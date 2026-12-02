#!/usr/bin/env bash
# Prepares a release of the theme:
#   1. writes the release date and version into the \ProvidesPackage line of
#      every theme file (in place, so @semantic-release/git commits them),
#   2. builds beamer-fontys.zip for manual installation.
#
# Called by semantic-release (prepareCmd in .releaserc.json) with the new
# version. The build workflow runs it with a test version on every PR.
#
# Usage: .github/scripts/prepare-release.sh <version>   e.g. 1.2.0 or v1.2.0
set -euo pipefail

version=${1:?usage: prepare-release.sh <version>}
version=${version#v}
date=$(date -u +%Y/%m/%d)

cd "$(dirname "$0")/../.."

files=(beamer*themeFontys.sty)
for file in "${files[@]}"; do
    # [<date> v<version> <description>]: keep the description.
    sed -i -E "s|^(\\\\ProvidesPackage\\{[^}]+\\}\\[)[0-9/]+ v[^ ]+ |\\1$date v$version |" "$file"
    if ! grep -qF "[$date v$version " "$file"; then
        echo "::error file=$file::could not write the version into the \\ProvidesPackage line"
        exit 1
    fi
done

# The zip holds one folder, so it can be unzipped straight into the
# tex/latex directory of a texmf tree. The fixed name keeps the download URL
# of the latest release stable.
staging=$(mktemp -d)
trap 'rm -rf "$staging"' EXIT
mkdir "$staging/beamer-fontys"
cp "${files[@]}" logo_* LICENSE README.md "$staging/beamer-fontys/"
rm -f beamer-fontys.zip
(cd "$staging" && zip -qr - beamer-fontys) > beamer-fontys.zip

echo "Prepared v$version ($date): ${#files[@]} theme files stamped, beamer-fontys.zip created"
