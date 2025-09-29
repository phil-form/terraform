Exercice 03 - instructions:

1. Créez préalablement les ressources nécessaires (S3 bucket + DynamoDB table / Storage account + container / GCS bucket).
2. Ajoutez le bloc backend dans votre terraform configuration.
3. terraform init -reconfigure
4. terraform plan && terraform apply
5. Pour migrer un état local: terraform init -migrate-state -reconfigure
6. Vérifiez que le fichier .terraform/terraform.tfstate.backup n'existe plus localement (après migration) et que l'état est visible dans le backend.
