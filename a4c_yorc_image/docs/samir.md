


1  yum update
    2  sudo yum update
    3  curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-latest.x86_64.rpm
    4  sudo rpm -Uvh minikube-latest.x86_64.rpm
    5  minikube start
    6  sudo yum remove docker                   docker-client                   docker-client-latest                   docker-common                   docker-latest                   docker-latest-logrotate                   docker-logrotate                   docker-engine
    7  sudo yum install -y yum-utils
    8  sudo yum-config-manager     --add-repo     https://download.docker.com/linux/centos/docker-ce.repo
    9  sudo yum-config-manager --enable docker-ce-nightly
   10  sudo yum install docker-ce docker-ce-cli containerd.io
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
   
   
   "minikube service web --url"
   https://kubernetes.io/docs/tasks/access-application-cluster/ingress-minikube/
   
   
   https://signoz.io/blog/celery-worker/
   kubectl describe svc uisvc
   https://minikube.sigs.k8s.io/docs/handbook/addons/ingress-dns/
   
   
   https://github.com/dockersamples/k8s-wordsmith-demo/blob/master/kube-deployment.yml
   
   
   kubectl port-forward service/hello-minikube 8080:8080
