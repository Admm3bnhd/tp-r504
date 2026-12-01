#!/bin/bash
# Q2.6 - comptage des reponses de chaque serveur
cd "$(dirname "$0")"
./boucle.sh | sort | uniq -c
