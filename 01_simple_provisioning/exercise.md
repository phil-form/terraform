# Exercice 01 — Configuration et provisionnement d'infrastructures simples (AWS/Azure/GCP)

Objectif:
- Créer une infrastructure minimale sur le cloud choisi (AWS, Azure ou GCP).
- Provisionner une VM (EC2 / Virtual Machine / Compute Engine) et une règle de pare-feu pour SSH/RDP.
- Appliquer des tags/labels et outputs simples.

Tâches:
1. Choisissez un provider (AWS / azurerm / google) et initialisez Terraform.
2. Créez une ressource de réseau basique (VPC / Virtual Network / VPC network).
3. Créez une VM avec une clé SSH (ou mot de passe pour Windows).
4. Déclarez des outputs pour l'adresse IP publique et l'ID de la VM.

Contraintes:
- N'incluez pas de credentials dans le code : utilisez des variables d'environnement ou le mécanisme d'authentification du provider.
- Détruisez l'infrastructure après vérification pour éviter des coûts.

Fichiers attendus:
- main.tf, variables.tf, outputs.tf, provider.tf, README.md (expliquer comment exécuter)

