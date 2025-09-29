# Exercice 04 — Création de modules réutilisables pour des environnements complexes

Objectif:
- Construire une collection de modules (network, compute, database, monitoring).
- Composer ces modules dans une architecture 'env' (dev, staging, prod) avec variables, workspaces ou dossiers par environnement.
- Ajouter des tests basiques (terraform validate, tflint, checkov suggestions).

Tâches:
1. Créez skeletons pour modules: network, compute, db.
2. Montrez comment exposer outputs utiles (subnet_ids, db_endpoint, security_group_ids).
3. Décrivez la structure des dossiers pour multi-env.
