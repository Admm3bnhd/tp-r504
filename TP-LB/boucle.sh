#!/bin/bash
# Q2.5 - 500 appels sur le port 83
for i in $(seq 1 500)
do
    curl -s http://localhost:83
done
