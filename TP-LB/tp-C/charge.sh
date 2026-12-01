#!/bin/bash
# 3.3 - 1000 requetes, 100 en parallele, avec hey
hey -n 1000 -c 100 http://localhost:8080/
