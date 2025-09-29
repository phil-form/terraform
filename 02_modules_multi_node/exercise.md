# Exercice 02 — Utilisation des modules pour gérer une infrastructure multi-noeuds

Objectif:
- Créer un module réutilisable qui provisionne un "node" (VM + disque + security group).
- Utiliser ce module pour déployer un cluster de N nœuds (compter 3 par défaut).
- Paramétrer le module pour supporter des variables: instance_type, image, count, userdata, tags.

Tâches:
1. Créez le dossier modules/node avec main.tf, variables.tf et outputs.tf.
2. Implémentez root/main.tf qui appelle le module avec count = var.node_count.
3. Ajoutez un output listant toutes les adresses IP des nœuds.

