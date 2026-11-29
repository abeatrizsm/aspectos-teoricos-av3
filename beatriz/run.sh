#!/bin/bash
set -e
./cleanup.sh

java -jar lib/jflex-full-1.9.1.jar beatriz.flex
java -jar lib/java-cup-11b.jar -parser parser -symbols sym beatriz.cup
javac -cp ".:lib/java-cup-11b.jar" *.java
java -cp ".:lib/java-cup-11b.jar" Main "${1:-oi.bia}"
