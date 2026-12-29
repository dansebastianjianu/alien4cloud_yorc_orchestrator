

# How  to build on my sandbox
go build -o sdfajdyorcplugin && ssh root@centos-a4cyorc 'systemctl stop yorc && rm /opt/yorc/plugins/*' && scp -p sdfajdyorcplugin root@centos-a4cyorc:/opt/yorc/plugins && ssh root@centos-a4cyorc "chmod +x /opt/yorc/plugins/sdfajdyorcplugin && systemctl restart yorc"