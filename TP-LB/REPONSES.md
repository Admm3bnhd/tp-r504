# TP Load Balancing – Réponses

## Partie 2
- Q2.1 : tp-A/Dockerfile + tp-A/default.conf
- Q2.2 : start.sh   (lancer avec ./start.sh)
- Q2.3 : 
  - navigateur : http://localhost:81 -> Hello 1, :82 -> Hello 2, :83 -> le load-balancer
  - curl : `curl localhost:83` plusieurs fois -> Hello 1 / Hello 2 en alternance
  - Pourquoi ça semble ne pas marcher avec un navigateur : à chaque rechargement le navigateur
    fait 2 requêtes (la page + /favicon.ico). Le round-robin envoie donc toujours la page
    au même serveur et le favicon à l'autre. En plus, le navigateur garde la page en cache.
    curl ne fait qu'une requête, sans cache : on voit bien l'alternance.
- Q2.4 : stop.sh
- Q2.5 : boucle.sh (500 x curl sur le port 83)
- Q2.6 : compte.sh -> `./boucle.sh | sort | uniq -c`
  Résultat attendu : 250 Hello 1 / 250 Hello 2 -> oui, la répartition est 50/50 (round-robin).
- Q2.7 : poids 3 pour nginx1 (port 81) et 1 pour nginx2 (voir tp-A/default.conf.q27) :
      cp tp-A/default.conf.q27 tp-A/default.conf
      ./stop.sh ; ./start.sh ; ./compte.sh
  Résultat attendu : 375 Hello 1 / 125 Hello 2 (75 % / 25 %).

## Partie 3.1 (tp-B)
    cd tp-B ; docker-compose up      (ou docker-compose up --build)
    http://localhost:8080  -> serveur 1 / serveur 2 en alternance
Note : nginx.conf garde la même structure que dans la partie 2. Seuls les noms des
serveurs changent (s-app1:5000 et s-app2:5000) : nginx1/nginx2 n'existent pas dans
ce stack, et nginx refuserait de démarrer.

## Partie 3.2 (tp-C)
Un seul dossier appli : la page affiche "serveur <HOSTNAME>", soit l'Id du conteneur.
    cd tp-C ; docker-compose up --build

## Partie 3.3 (scaling)
    cd tp-C
    docker-compose -f docker-compose-scale.yml up --build --scale app=5
    docker ps                       -> 5 conteneurs app + 1 nginx
    curl localhost:8080 (plusieurs fois) -> 5 Id différents
    ./charge.sh                     -> hey -n 1000 -c 100 http://localhost:8080/
hey affiche le nombre de requêtes par seconde, la répartition des temps de réponse
et les codes HTTP. Les requêtes sont réparties sur les 5 instances.
Installation de hey : sudo pacman -S hey (Arch) / sudo apt install hey (Debian/Ubuntu).
