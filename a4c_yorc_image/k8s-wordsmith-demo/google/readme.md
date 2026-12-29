# Préparation du compte google 
outil gcloud : 
https://cloud.google.com/sdk/docs/install-sdk

La ref vers ma page admin projet : (pour l'instant y'a que mon compt egoogle qui y accède)
https://console.cloud.google.com/billing/017E66-1C65ED-A6397C?project=sdfajd

https://registry.terraform.io/providers/hashicorp/google/latest/docs/guides/using_gke_with_terraform


/// Install gcloud : 
tar -xf google-cloud-cli-394.0.0-linux-x86_64.tar.gz
./google-cloud-sdk/install.sh
/// autoriser le SDK à accéder à GCP avec mes credentials 
gcloud init
/// Finally, add your account to the Application Default Credentials (ADC). This will allow Terraform to access these credentials to provision resources on GCloud.
gcloud auth application-default login

<= ces étapes nécessitent d'aller se logger dans google pour chercher des tokens qu'on redonne au machin. Bref relou

/// activer le service GKE
gcloud services enable container.googleapis.com

# BLABLA


Provision a GKE Cluster (Google Cloud) : 
https://learn.hashicorp.com/tutorials/terraform/gke?in=terraform/kubernetes&utm_source=WEBSITE&utm_medium=WEB_IO&utm_offer=ARTICLE_PAGE&utm_content=DOCS&_ga=2.175583008.368457630.1658947316-1508928665.1657013129



