# Exercice 05 — Déploiement d’une infrastructure complète sur plusieurs plateformes cloud

Objectif:
- Déployer une architecture complète (network, bastion, cluster de nodes, load balancer, storage) répartie sur 2 clouds (ex: AWS + GCP).
- Montrer comment organiser le code (modules partageables, providers multiples) et comment orchestrer le déploiement (scripts, CI).

Tâches:
1. Exemple de provider blocks pour aws et google.
2. Utiliser providers alias et modules qui acceptent providers externes.
3. Démontrer un pattern pour outputs partagés et communication inter-cloud (ex: peering doc ou VPN).
