#!/bin/bash

localstack config validate
docker compose up -d

awslocal sqs create-queue --queue-name test-queue
awslocal sqs list-queues


#awslocal rds create-db-cluster \
#    --db-cluster-identifier db1 \
#    --engine aurora-postgresql \
#    --database-name test \
#    --master-username myuser \
#    --master-user-password mypassword

#export AWS_PROFILE="localstack"
export AWS_ACCESS_KEY_ID="test"
export AWS_SECRET_ACCESS_KEY="test"
export AWS_DEFAULT_REGION="us-east-1"

aws --endpoint-url=http://localhost:4566 kinesis list-streams