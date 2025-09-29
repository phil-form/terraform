# Exercice 03 — Mise en place d’un backend distant pour stocker et partager l'état

Objectif:
- Configurer un backend distant pour partager l'état entre plusieurs utilisateurs/CI.
- Implémenter verrouillage d'état si disponible (DynamoDB pour AWS, Storage account container + blob lock pour Azure, GCS + state locking via Google).

Tâches:
1. Montrez un exemple de backend S3 + DynamoDB (AWS).
2. Montrez un exemple de backend azurerm (Storage account).
3. Montrez un exemple GCS bucket backend.
4. Expliquez les étapes pour migrer l'état local vers le backend et vérifier le verrouillage.

