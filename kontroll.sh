#!/bin/sh
# Varje menyrad ska se ut som "- Namn: 35 kr"
fel=$(grep '^- ' meny.md | grep -Ev '^- [^:]+: [0-9]+ kr$')
if [ -n "$fel" ]; then echo "FEL i meny.md:"; echo "$fel"; exit 1; fi
echo "meny.md OK"
