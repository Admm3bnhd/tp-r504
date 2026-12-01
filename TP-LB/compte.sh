#!/bin/bash
# Q2.6 - comptage des reponses de chaque serveur
cd ~/tp-r504/TP-LB/
./boucle.sh | sort | uniq -c
