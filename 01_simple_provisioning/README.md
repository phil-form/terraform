Exercice 01 - instructions d'exécution:

1. Exportez vos credentials (ex: AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY or use your cloud CLI).
2. terraform init
3. terraform plan -var 'ami_id=ami-0xxxxx' -var 'ssh_public_key_path=/home/user/.ssh/id_rsa.pub'
4. terraform apply -var 'ami_id=ami-0xxxxx' -auto-approve
5. Vérifiez la VM, puis terraform destroy -auto-approve
