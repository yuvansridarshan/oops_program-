#!/bin/bash
# Compiles every experiment into /lab/classes/<experiment folder>
set -e
LAB=${LAB:-/lab}
FX="--module-path /usr/share/openjfx/lib --add-modules javafx.controls,javafx.media"
CP="$LAB/lib/*"

cd "$LAB"
for d in Exp*/; do
    d=${d%/}
    out=$LAB/classes/$d
    mkdir -p "$out"
    opts=""
    case $d in Exp14_*|Exp15_*) opts=$FX ;; esac
    echo "Compiling $d"
    javac -nowarn -cp "$CP" $opts -d "$out" $(find "$d/src" -name '*.java')
    (cd "$d/src" && find . -type f ! -name '*.java' -exec cp --parents {} "$out" \;)
done
