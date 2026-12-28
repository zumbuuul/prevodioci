#!/bin/sh
set -eu
cd "$(dirname "$0")/src"

# Generatori se pokrecu odvojeno od biblioteke koju koristi MPParser.
java -cp ../jcup/java_cup_v10k java_cup.Main -parser MPParser -symbols sym < parser.cup
java -cp ../../JFLEX/lib/JFlex.jar JFlex.Main --nobak spec.flex

# Stare verzije generatora ostavljaju razmake na krajevima redova.
sed -i 's/[[:blank:]]*$//; ${/^$/d;}' MPLexer.java MPParser.java sym.java
