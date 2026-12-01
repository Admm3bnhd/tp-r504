#!/bin/bash
# Q2.4 - arret des conteneurs et suppression du reseau
docker stop nginx1 nginx2 nginx-lb
# nginx1 et nginx2 sont supprimes automatiquement (--rm), pas nginx-lb
docker rm nginx-lb
docker network rm tplb
