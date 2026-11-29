#!/bin/bash
set -e
./cleanup.sh

java -jar lib/jflex-full-1.9.1.jar receita.flex
java -jar lib/java-cup-11b.jar -parser parser -symbols sym receita.cup
javac -cp ".:lib/java-cup-11b.jar" *.java

if [ $# -gt 0 ]; then
    java -cp ".:lib/java-cup-11b.jar" Main "$@"
else
    java -cp ".:lib/java-cup-11b.jar" Main testes/*.txt
fi
