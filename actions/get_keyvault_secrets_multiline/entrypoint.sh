#!/bin/bash

servicePrincipalId=$(jq -r '.clientId' <<< ${3})
servicePrincipalKey=$(jq -r '.clientSecret' <<< ${3})
tenantId=$(jq -r '.tenantId' <<< ${3})
subscriptionId=$(jq -r '.subscriptionId' <<< ${3})


az login --service-principal -u $servicePrincipalId -p  $servicePrincipalKey --tenant $tenantId
az account set -s $subscriptionId

IFS=',' read -r -a secrets <<< "$1"

for secretName in ${secrets[@]}
do
  VALUE=$(az keyvault secret show --name $secretName --vault-name $2 --query value --output tsv)
  echo "$secretName<<EOF" >> $GITHUB_OUTPUT
  echo "$VALUE" >> $GITHUB_OUTPUT
  echo "EOF" >> $GITHUB_OUTPUT
done