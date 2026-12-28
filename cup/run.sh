#!/bin/sh
set -eu
cup=$(cd "$(dirname "$0")" && pwd)
runtime="$cup/lib/jcup_runtime.jar"
out="$cup/../out/cup"

if [ "$#" -eq 0 ]; then
    set -- "$cup/src/input.txt"
fi

mkdir -p "$out"
javac -encoding UTF-8 -cp "$runtime" -sourcepath "$cup/src" -d "$out" \
    "$cup/src/MPLexer.java" "$cup/src/MPParser.java" "$cup/src/sym.java"
exec java -cp "$out:$runtime" MPParser "$@"
