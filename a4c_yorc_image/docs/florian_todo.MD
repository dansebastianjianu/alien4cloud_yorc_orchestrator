trucs à faire sur yorc/A4C ? 

- prochaine étape : 
chacun de nous, chacun va un sur amazon, un sur google, un sur azure, 
=> créer un kubecontainer d'appli avec une base de données


vaudrait mieux qu'on parte d'un template de deploiement kube commun et qu'on le décline sur notre cloud
chacun d'entre nous on peut se faire un minikube?  
il faudrait le tester en standalone 


https://github.com/dockersamples/example-voting-app
https://github.com/dockersamples
https://github.com/dockersamples/k8s-wordsmith-demo


### SECURITE
Portaildulibre pourri


### Stockage des binaires "chiants" à récupérer : besoin d'un repo
JDK15 : https://www.oracle.com/java/technologies/javase/jdk15-archive-downloads.html


### GKE terraform


#### Compte de service
Pour pouvoir y installer un yorc et que terraform puisse y fonctionner en utilisant un compte de service, si la machine est hors du google cloud on peut utiliser : 
https://cloud.google.com/iam/docs/creating-managing-service-account-keys#creating

On obtient ainsi un JSON : 
```
{
  "type": "service_account",
  "project_id": "PROJECT_ID",
  "private_key_id": "KEY_ID",
  "private_key": "-----BEGIN PRIVATE KEY-----\nPRIVATE_KEY\n-----END PRIVATE KEY-----\n",
  "client_email": "SERVICE_ACCOUNT_EMAIL",
  "client_id": "CLIENT_ID",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://accounts.google.com/o/oauth2/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/SERVICE_ACCOUNT_EMAIL"
}
```

qu'il faudra **sécuriser** (parce que ça donne pas mal de droits, en tout cas par défaut) et placer dans un fichier sur la machine du yorc, et pointer une variable d'env GOOGLE_APPLICATION_CREDENTIALS vers le chemin de ce fichier. (on peut aussi imaginer templatiser ce fichier à partir d'inputs contenant les secrets ... Inputs qui devront aussi etre sécurisés le cas échéant)

Si la machine est dans le google cloud on peut y associer le compte de service sans avoir besoin d'y stocker les credentials et terraform se débrouillera 
If you are running Terraform in a machine on Google Cloud, you can configure that instance or cluster to use a Google Service Account (https://cloud.google.com/compute/docs/authentication) . This allows Terraform to authenticate to Google Cloud without a separate credential/authentication file. Ensure that the scope of the VM/Cluster is set to or includes https://www.googleapis.com/auth/cloud-platform.


préparation du compte : 

https://cloud.google.com/sdk/docs/install-sdk

https://console.cloud.google.com/billing/017E66-1C65ED-A6397C?project=sdfajd

https://registry.terraform.io/providers/hashicorp/google/latest/docs/guides/using_gke_with_terraform

/// Install gcloud : 
tar -xf google-cloud-cli-394.0.0-linux-x86_64.tar.gz
./google-cloud-sdk/install.sh
/// autoriser le SDK à accéder à GCP avec mes credentials 
gcloud init
/// Finally, add your account to the Application Default Credentials (ADC). This will allow Terraform to access these credentials to provision resources on GCloud.
gcloud auth application-default login

sudo yum install -y yum-utils
sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo
sudo yum -y install terraform
terraform  version
terraform init

#You are trying to create the Kubernetes Cluster. But you didn't enable the service. In GCP, you need to enable the service first, then only you can use the service. The following command you can use to enable the service.
gcloud services enable container.googleapis.com

terraform apply

Il faut utiliser un service account => 
https://www.youtube.com/watch?v=qf_fsOEj-OU&ab_channel=CODEMENTAL
?? ?? 

=> maintenant variabiliser les playbooks

XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX


### Virtualbox/tests minkube

Installé VBox 6.1.34 r150636 
nombre de CPUs >=2
Setup partage de disque
utiliser bridge port (network)
Apparemment  l'install des vboxadditions doit se faire comme  ça 
https://www.virtualbox.org/manual/UserManual.html#mountingadditionsiso
sinon le partage de disque et autre foirera

Pour ne pas démarrer la GUI de ubuntu une fois que tout est installé (y compris guest additions):
sudo systemctl set-default multi-user


installer docker comme base à minikube
XXXXX  https://www.linuxtechi.com/install-use-docker-on-ubuntu/  <= en fait c'est inutile a priori car on ne veut pas utiliser le driver "docker" dans une VM virtualbox
https://www.linuxtechi.com/how-to-install-minikube-on-ubuntu/

https://webme.ie/how-to-run-minikube-on-a-virtualbox-vm/
minikube dans une VM VirtualBox doit etre lancé dans un "None (bare-metal) driver", et etre lancé en tant que root
 du coup l'installation de docker était inutile ?
sudo apt-get install -y conntrack
sudo minikube config set vm-driver none
sudo sysctl fs.protected_regular=0
sudo minikube start  --cpus=2 --extra-config=kubeadm.ignore-preflight-errors=NumCPU
???sudo minikube start  --cpus=2 --extra-config=kubeadm.ignore-preflight-errors=NumCPU --driver=none
 
##  diag minikube : 
minikube start --alsologtostderr
 
## virtualbox avec centos
https://resources.infosecinstitute.com/topic/installing-configuring-centos-7-virtualbox/
 https://www.tecmint.com/install-virtualbox-guest-additions-in-centos-rhel-fedora/
sudo usermod -G vboxsf $USER

 
 
##truc de  Samir avec CentOS : 
https://computingforgeeks.com/install-mirantis-cri-dockerd-as-docker-engine-shim-for-kubernetes/
VER=$(curl -s https://api.github.com/repos/Mirantis/cri-dockerd/releases/latest|grep tag_name | cut -d '"' -f 4|sed 's/v//g')
echo $VER
sudo yum install conntrack
wget https://github.com/Mirantis/cri-dockerd/releases/download/v${VER}/cri-dockerd-${VER}.amd64.tgz
tar xvf cri-dockerd-${VER}.amd64.tgz
sudo mv cri-dockerd/cri-dockerd /usr/local/bin/

wget https://raw.githubusercontent.com/Mirantis/cri-dockerd/master/packaging/systemd/cri-docker.service
wget https://raw.githubusercontent.com/Mirantis/cri-dockerd/master/packaging/systemd/cri-docker.socket
sudo mv cri-docker.socket cri-docker.service /etc/systemd/system/
sudo sed -i -e 's,/usr/bin/cri-dockerd,/usr/local/bin/cri-dockerd,' /etc/systemd/system/cri-docker.service
sudo  chown root:root /etc/systemd/system/cri-docker.s*
sudo semanage fcontext -m -t systemd_unit_file_t -s system_u /usr/lib/systemd/system/cri-docker.service
sudo restorecon -vF /etc/systemd/system/cri-docker.service
sudo semanage fcontext -m -t systemd_unit_file_t -s system_u /usr/lib/systemd/system/cri-docker.socket
sudo restorecon -vF /etc/systemd/system/cri-docker.socket
VER=$(curl -s https://api.github.com/repos/kubernetes-sigs/cri-tools/releases/latest|grep tag_name | cut -d '"' -f 4|sed 's/v//g')
echo $VER
https://github.com/kubernetes-sigs/cri-tools/releases/download/v${VER}/crictl-v${VER}-linux-amd64.tar.gz
tar xvf crictl-v${VER}-linux-amd64.tar.gz
sudo mv crictl /usr/local/bin/
sudo visudo : 
Defaults    secure_path = /sbin:/bin:/usr/sbin:/usr/bin => Defaults    secure_path = /sbin:/bin:/usr/sbin:/usr/bin:/usr/local/bin
semanage fcontext -a -t bin_t -s system_u /usr/local/bin/crictl
semanage fcontext -a -t bin_t -s system_u /usr/local/bin/cri-dockerd
restorecon -vF /usr/local/bin/crictl /usr/local/bin/cri-dockerd
reboot

????????? désactiver SELinux ?
https://stackoverflow.com/questions/58093910/how-to-start-minikube-on-specific-network

1  yum update
    2  sudo yum update
    3  curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-latest.x86_64.rpm
    4  sudo rpm -Uvh minikube-latest.x86_64.rpm
    5  minikube start
    6  sudo yum remove docker                   docker-client                   docker-client-latest                   docker-common                   docker-latest                   docker-latest-logrotate                   docker-logrotate                   docker-engine
    7  sudo yum install -y yum-utils
    8  sudo yum-config-manager     --add-repo     https://download.docker.com/linux/centos/docker-ce.repo
    9  sudo yum-config-manager --enable docker-ce-nightly
   10  sudo yum install docker-ce docker-ce-cli containerd.io (--allowerasing ? )
   11  minikube start
   12  sudo docker run hello-world
   13  sudo systemctl start docker
   14  minikube start
   15  sudo minikube start
   16  minikube start
   17  sudo minikube start
   18  sudo systemctl start docker
   19  sudo minikube start
   20  minikube start
   21  sudo usermod -aG docker $USER && newgrp docker
   
   
   

   ### Scénarios de communication : 
   Blague pourrie : un gamin/étudiant veut tricher à ses exams et utiliser A4C pour faire une install un peu compliquée d'un APache dans un k8S ? 

   - rendre service/donner des idées au client/ "aider" le client  gratos avec des conseils
   - au lieu de shooter des messages, je fais des "contenus" qui aident le client et qui le font penser à moi

   un post sur linkedin fait 3000 "impressions".
   tu prends 30minutes pour faire un truc 
   Diffuser des petites astuces, faire des carousels 

   "etre à l'aise avec qui je suis "

   ce qui est important c'est la régularité

   vous n'etes pas un youtuber, l'essentiel ce n'est pas la qualité du montage mais la qualité des propos
   faire des vidéos qui apportent de la valeur plus que des videos qui divertissent
   celles que tu fais au jour le jour te differencient des auters, donner des astuces que les autres ne donnent pas 

   tiktok pour ratisser large, utiliser des extraits de youtube

    instagram permet le mieux  de communiquer avec la communauté

    quand vos clients parlent de vous vous faites un service de qualité

   le #nocode
   
   
   
### install a4c spray sur ma sandbox 
####  d'abord on installe les LXD (https://www.cyberciti.biz/faq/set-up-use-lxd-on-centos-rhel-8-x/)
sudo yum install https://dl.fedoraproject.org/pub/epel/epel-release-latest-8.noarch.rpm
Virer le fichier de /etc/yum.repos.d

yum update
yum update --skip-broken
yum update --skip-broken --allowerasing
ouvrir les ports de l'extérieur déjà (le dummy server python https://gist.github.com/ikwattro/15cf45d4e2a5df0d38a904328e88ded9 est utile pour test ça)

firewall-cmd --zone=public --list-ports
firewall-cmd --zone=public --permanent --add-port 8443/tcp
firewall-cmd --reload
firewall-cmd --zone=public --list-ports
firewall-cmd --zone=public --permanent --add-port 9000/tcp
firewall-cmd --zone=public --permanent --add-port 8500/tcp
firewall-cmd --zone=public --permanent --add-port 5678/tcp
firewall-cmd --zone=public --permanent --add-port 8200/tcp
firewall-cmd --zone=public --permanent --add-port 9200/tcp
firewall-cmd --zone=public --permanent --add-port 9300/tcp
firewall-cmd --reload

 grubby --args="namespace.unpriv_enable=1" --update-kernel="$(grubby --default-kernel)"
 sh -c 'echo "user.max_user_namespaces=2147483647" >> /etc/sysctl.d/99-userns.conf'
 shutdown -r now
 
 yum install snapd
ln -s /var/lib/snapd/snap /snap
systemctl enable --now snapd.socket
systemctl status snapd.socket
systemctl status snapd.service
systemctl enable snapd.service
systemctl start snapd.service
systemctl status snapd.service
reboot

snap install lxd
sudo usermod -a -G lxd fsnode
newgrp lxd
id
exit

lxc list
lxd init
lxc list
lxc info
lxc network set lxdbr0 ipv4.firewall false

firewall-cmd --get-active-zones
sudo firewall-cmd --add-interface=lxdbr0 --zone=trusted
sudo firewall-cmd --get-active-zones
lxc image list images:
lxc image list images: | grep -i centos
lxc launch images:centos/8/amd64 centos-a4cyorc
lxc launch images:centos/8-Stream centos-a4cyorc
lxc list
lxc info centos-a4cyorc
df -k .
sudo firewall-cmd --get-default-zone
sudo firewall-cmd --zone=public --permanent --add-forward-port=port=5678:proto=tcp:toport=5678:toaddr=10.125.179.87
lxc exec centos-a4cyorc sh
history
firewall-cmd --zone=public --list-ports
sudo firewall-cmd --zone=public --list-ports
sudo firewall-cmd --zone=public --list-forward-ports
sudo firewall-cmd --zone=public --permanent --add-forward-port=port=5678:proto=tcp:toport=5678:toaddr=10.125.179.87
firewall-cmd --reload
sudo -sfirewall-cmd --reload
sudo firewall-cmd --reload
sudo firewall-cmd --zone=public --list-forward-ports
lxc exec centos-a4cyorc sh
sudo firewall-cmd --zone=public --permanent --add-forward-port=port=9000:proto=tcp:toport=9000:toaddr=10.125.179.87
sudo firewall-cmd --zone=public --permanent --add-forward-port=port=8500:proto=tcp:toport=8500:toaddr=10.125.179.87
sudo firewall-cmd --zone=public --permanent --add-forward-port=port=8200:proto=tcp:toport=8200:toaddr=10.125.179.87
sudo firewall-cmd --zone=public --permanent --add-forward-port=port=9200:proto=tcp:toport=9200:toaddr=10.125.179.87
sudo firewall-cmd --zone=public --permanent --add-forward-port=port=9300:proto=tcp:toport=9300:toaddr=10.125.179.87
sudo firewall-cmd --zone=public --permanent --add-forward-port=port=8443:proto=tcp:toport=8443:toaddr=10.125.179.87

firewall-cmd --reload
#### IP Fixes 
lxc stop centos-a4cyorc
lxc network attach lxdbr0 centos-a4cyorc eth0 eth0

lxc config device set centos-a4cyorc eth0 ipv4.address 10.125.179.87
lxc stop centos-cible
lxc network attach lxdbr0 centos-cible eth0 eth0
lxc config device set centos-cible eth0 ipv4.address 10.125.179.79


setupper le /etc/hosts

#### installer ssh server sur les LXC

yum install openssh-server
systemctl restart sshd 
mkdir 700 .ssh
cd .ssh/
touch 600 authorized_keys
vi authorized_keys
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQD4zsLpoZ6/CjwbFMqRYgBdbgT+kO9616hMmgRGJiJJquRhkKe7GR12/1kOQOSzzp0YR/rG9OOWcn0YfY05B67fUQ9vS216UKoJlseoDGEYkHXBArHzEktZbyWxm15D4F5WPNdBmLbfx1cYRMpJYdRi06+Pb/vjEq4Q6wt6J3ceAC4HcXXkDZJd6OTskfBFWbZDrPSmUjnr+BhjChhwltVGeofBSLrWkTiH6gZ6YpIWB7P+ZNkwlYe11aLFFxjx3rh4efyz3WBA0Z/dMr+XJirbcNPY+wi/MVIVTeh0ueFC90IL8CaoVOlVyiP63cDbCoyCGerdcbiKEiz3XWOyXaGiDkXEI9cEAa2igCaOUpzD5A2ndKhif1t4oSMsH2cocYyxchiNbBH8Ku6HfqO3b4/a3bPHCE5eJzoO+ly/A4OjE0RuiXL7XXq3SKgIjngLId9uld/C5nGvmTlnit+Aj+qvq1y9uoAhdTGVTtEdxhX6hhmNdUBUaJTeTi3Gd0VCydc= fsnode@centbox

#### ensuit on installe a4c


rpm --import https://artifacts.elastic.co/GPG-KEY-elasticsearch


