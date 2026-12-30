#!/bin/sh
set -e
dpkg-buildpackage -us -uc -b
mkdir -p debs
mv ../basalt-welcome_*.deb debs/ 2>/dev/null || true
